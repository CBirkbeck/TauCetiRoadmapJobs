Verdict: design
Name: ContinuousRankLatticesAndFiltrations
Base: none
Owner: none

# Continuous rank lattices and their filtrations: real-valued modular lattices, submodule systems with a real rank, and square-integrable filtrations

Filed as board issue #36759. Its continuation, ContinuousRankLatticesAndFiltrationsPartII, is the open target #36760 (no file on the board yet). It builds on this roadmap and restates none of it. Nothing on main, in the open roadmap pull requests, on the board or in the pinned libraries owns the objects below (see the report), so this is a new roadmap with no base.

## Numbering used in this brief

T1–T14 are the filed §§1–14, with the filed parts (a), (b), …. The Part II target cites this roadmap by those filed numbers: §§6(a), 6(g), 9, 10, 11(a), 12(f), 13, 13(a), 14(a), 14(c) and "§§1–14". The design therefore keeps a table from the filed numbers to its own section numbers in its plan and README, so that the Part II triage can translate the citations.

## Scope

The roadmap owns the theory of a lattice carrying a real, strictly monotone, modular function with monotone sequential limits, and of the square-integrable ℝ-indexed filtrations of such a lattice. It has three strands.

- **Real-valued lattices (T1–T2).** Modularity, the rank distance and its completeness, directed joins and their distributive laws, and the two-chain identity in a modular lattice.
- **Submodule systems (T3–T8).** Families of submodules of all finite powers W^ι of a module over a commutative ring, closed under meets, sums and matrix images and preimages. A relative size with four axioms makes the rank modular. Finite-mass systems, whose subspace lattices are continuous rank lattices. Separation, completion, congruence quotients and ultraproducts. Products, sub-quotients, lax morphisms, graded systems, generated closures and group actions. The coordinate algebra. Independent families.
- **L² filtrations (T9–T14).** Their definition and operations, the joint rank measure of two filtrations, the L² distance and the moments, completeness and density of finite-step filtrations, the sup-convolution, and the supermodularity and superadditivity of integrated degrees.

**Not restated (Mathlib).** The design imports these:
- modular lattices (`IsModularLattice`);
- Stieltjes functions and their measures (`StieltjesFunction.measure`);
- uniqueness of finite measures that agree on a generating π-system (`MeasureTheory.ext_of_generate_finite`);
- the Lebesgue integral and Fubini's theorem (`MeasureTheory.integral_prod`);
- Radon–Nikodym derivatives (`MeasureTheory.Measure.rnDeriv`);
- ultrafilters and limits along them (`Ultrafilter`, `Filter.Germ`);
- matrices over a commutative ring indexed by finite types.

Each name was checked in the pinned Mathlib.

**Library carriers to reuse.**
- Tau Ceti's `TauCeti.FiniteMeasuredSets μ` and its separation quotient, the measure algebra of a finite measure as a generalized Boolean algebra with the metric μ(A △ B) (TauCeti/MeasureTheory/Measure/FiniteMeasuredSets.lean). This is the carrier for the measure-algebra Check of T1. For a finite measure the design adds the top element.
- Tau Ceti's `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean) may express the supermodularity in T14, applied to −deg.

**Not in this roadmap.**
- ContinuousRankLatticesAndFiltrationsPartII (#36760) owns: Hadamard spaces and cones over them, the CAT(0) cone of L² filtrations, functional calculus, opposite filtrations, the canonical (Harder–Narasimhan type) filtration of a supermodular degree, ultralimits, and further inequalities.
- Harder–Narasimhan series for a lattice with an ℕ-valued modular rank already exist as Tau Ceti's `TauCeti.RankDegree` (TauCeti/Order/HarderNarasimhan/Basic.lean). That bears on Part II §20, not here.
- The later roadmaps of the source family, which the filed text names and which are not filed yet, own:
  - shift lattices, lattice systems with a real shift, closed systems over ℤ and places;
  - the realisation of labelled matrix rank functionals;
  - base change of finite-mass systems;
  - partition paths and Gaussian models.

**Boundaries with neighbours.**
- VonNeumannAlgebras owns the modularity of the projection lattice of a finite von Neumann algebra and the modularity of its centre-valued trace (V5.LatticeFinite). It also owns the measure algebra of a finite measure with its metric (Layer 2). This roadmap uses both only in Checks.
- MatroidOptimization §§4.2–4.3 and CooperativeGames §2.3 own the greedy argument for set functions on all subsets of a finite set. T14(b) runs the same argument on the upper sets of a product of two chains, the only sets where its function is defined. Those sections are references, not inputs.

**Generality decisions (binding on the design).**
- **G1 (T8).** Independence is defined for every finite-mass system over every commutative ring, without "mass 1" and without "over a field". The filed remark becomes a theorem: two families can be independent only if W = 0 or the mass is 1. The reason is that W^ι and W^κ lie in every generated family, so independence forces mass = mass². The source states the definition without the mass hypothesis (AAC26, Indep.lean), so the theorem marks where that definition is vacuous. The tensor-product example stays a Check over a field.
- **G2 (T13(b)).** The general centring of y is the shift by −m(y)/val(⊤) when val(⊤) > 0, which has first moment 0 at every total rank. The source's shift by −m(y) (AAC26, JointRankMeasure.lean) is the case val(⊤) = 1, and the design states it as that case. The filed identity m(shift_(−m(y))(y)) = m(y)·(1 − val(⊤)) stays.
- **G3 (T14(b)).** The hypothesis "P contains ⊥ and ⊤" is dropped. A finite-step filtration attains ⊤ and ⊥, because a finite chain has its join and its meet among its members, so the hypothesis follows from "all values in P".
- **G4 (T3, Check).** The family generated by the empty set has normal form p(ker k). It consists exactly of the subgroups {x ∈ W^ι : a·x + b·y = 0 for some y ∈ W^J} with matrices a, b over R, that is, the subgroups definable without parameters by positive primitive formulas. So the filed Check becomes "the pp-definable subgroups form the least submodule system on W", the case 𝒰 = ∅ of T3(c). It needs no model theory, and none of the pinned libraries has pp-formulas.
- **G5 (T1).** A continuous rank lattice may be defined on a bounded lattice, with completeness the theorem T1(c). The source instead extends `CompleteLattice` (AAC26, RealValuedLattice.lean). The two definitions agree, and the design states completeness as a theorem.
- **G6 (T3).** R stays commutative. A matrix acts R-linearly on W^ι only when its entries are central.

**Dependency order.** T9–T14 use only T1–T2, plus T4(b) for one example in T9: the filtration U ↦ U^ι of Sub(ι). The design may therefore place the filtration strand before the constructions T5–T8. The layers follow the dependencies, not the filed order.

## Final targets

Throughout, L is a lattice and val : L → ℝ.

- (i) val(a ⊔ b) + val(a ⊓ b) = val(a) + val(b).
- (ii) a < b implies val(a) < val(b).
- (iii) Every increasing sequence with val bounded above has an upper bound b with val(a_n) → val(b).
- (iv) Dually, every decreasing sequence with val bounded below has a lower bound b with val(a_n) → val(b).

Such (L, val) is a *real-valued lattice*. It is a *continuous rank lattice* if moreover it has ⊥ and ⊤ and val(⊥) = 0. Write rel(a, b) = val(a) − val(a ⊓ b) and rd(a, b) = val(a ⊔ b) − val(a ⊓ b). Status words (T1/T2/T3) are as filed. The locators are files of AAC26, under projects/11-abc-roth-subspace-class-groups/src/, abbreviated SS = P/Framework/SubmoduleSystems.

### Real-valued lattices

**T1. Rank distance, completeness, directed joins** (filed §1; T1).
- (a) L is modular.
- (b) rel satisfies the triangle inequality. rd is a metric, and (L, rd) is complete. val is 1-Lipschitz. rd(a ⊔ a′, b ⊔ b′) + rd(a ⊓ a′, b ⊓ b′) ≤ rd(a, b) + rd(a′, b′).
- (c) The bounds in (iii) and (iv) are the join and the meet of the sequence. A nonempty directed set with val bounded above has a join, and val of the join is the supremum of val. The same holds dually. A continuous rank lattice is a complete lattice, and in it b ⊓ ⨆ a_i = ⨆ (b ⊓ a_i) for directed families, with the dual law for codirected families.

Checks:
- subspaces of a finite-dimensional space with val the dimension;
- the measure algebra of a probability space, on the Tau Ceti carrier above;
- the pentagon, which admits no val.

Optional Check: the projection lattice of a finite factor with its faithful normal tracial state. Modularity and the trace identity come from VonNeumannAlgebras V5.LatticeFinite, and (iii)–(iv) come from normality. Classical comparison: valuation metrics, Loc10 Definition 3 and Lemma 4 (distributive case). Locators: SS/MeasuredSystems/RealValuedLattice.lean, SS/MeasuredSystems/DirectedPartialSups.lean, SS/L2Filtrations/AEqTop.lean.

**T2. Two chains in a modular lattice** (filed §2; T1). Let L be modular with ⊥, P and Q linear orders, and x : P → L and y : Q → L decreasing. Let s, t be finite subsets of P × Q. The meet of ⨆_(p∈s) x(p₁) ⊓ y(p₂) and ⨆_(q∈t) x(q₁) ⊓ y(q₂) equals ⨆_((p,q)∈s×t) x(max(p₁, q₁)) ⊓ y(max(p₂, q₂)). The route is the filed staircase identity. Locators: SS/MeasuredSystems/DirectedPartialSups.lean, CardDistBoundCondition.lean.

### Submodule systems

**T3. Submodule systems** (filed §3; T1). A submodule system over a commutative ring R is an R-module W with, for each finite type ι, a set Sub(ι) of submodules of W^ι. It contains 0, is closed under ∩ and +, and is closed under the image tA and the preimage t⁻¹B for every κ × ι matrix t. The matrix acts by (t·x)_k = Σ_i t_ki x_i.
- (a) W^ι ∈ Sub(ι), and Sub(ι) is a bounded sublattice. Sub is closed under:
  - direct sums A ⊕ B ∈ Sub(ι ⊕ κ);
  - products ∏_j A_j ∈ Sub(ι × J);
  - powers U^ι;
  - column images v·U;
  - the rectangle product S ⊠ T ∈ Sub(ι × κ) (columns in S, rows in T).
- (b) Morphisms are families of bounded-lattice homomorphisms Sub_M(ι) → Sub_N(ι) that commute with all images and preimages; no module map is part of a morphism. Surjective and injective morphisms, and group actions, are defined accordingly.
- (c) Normal form of the family generated by a set 𝒰 of one-coordinate distinguished subspaces: p(∏_(j∈J) U_j ∩ ker k), with U_j ∈ 𝒰 ∪ {W}.

Checks: a field with all subspaces distinguished; pp-definable subgroups as the least system (G4). Locators: SS/MeasuredSystems/MatrixActionAndDirectSum.lean, SystemsOfSubmodules.lean, SizeBound.lean; P/Framework/GaussianModelRealization/GaussianModels/BinaryGaussianModel.lean (rectangle product).

**T4. Measured and finite-mass systems; rank** (filed §4; T1). A measured system has rel : Sub(ι) × Sub(ι) → [0, ∞] with four axioms:
- (i) rel(A, B) = 0 when A ⊆ B;
- (ii) rel(A, A ∩ B) = rel(A, B);
- (iii) rel(A, C) = rel(A, B) + rel(B, C) for C ⊆ B ⊆ A;
- (iv) rel(tA + D, D) = rel(A, t⁻¹D).

Completeness and strictness are as filed. *Finite mass* means complete, strict and rel(W, 0) < ∞. In that case rank(A) = rel(A, 0) and mass = rank(W).
- (a) In every measured system: monotonicity in both arguments, the triangle inequality, and contraction under ∩ C, + C, images and preimages. Every step avoids subtraction in [0, ∞].
- (b) In a finite-mass system, rank is finite, strictly monotone and modular, and:
  - rank(W^ι) = card(ι)·mass;
  - rank–nullity rank(A) = rank(tA) + rank(A ∩ ker t);
  - additivity on ⊕ and ∏, and rank(U^ι) = card(ι)·rank(U);
  - images and preimages do not increase rd;
  - images commute with arbitrary joins and preimages with arbitrary meets.
- (c) Each Sub(ι) with val = rank is a continuous rank lattice of total rank card(ι)·mass.

Checks: a field with rel = dim(A/(A ∩ B)) has mass 1; K[x] gives a measured system that is not of finite mass. Classical comparison: Li21 Definition 3.1 and Theorem 3.3 (bivariant Sylvester module rank functions), comparison only. Locators: SS/MeasuredSystems/MeasuredSubmoduleSystem.lean, OverValuationCondition.lean, FiniteMassSubmoduleSystemSub.lean, RelIdentity.lean; SS/LatticeSystemsAndDegrees/Length.lean.

**T5. Separation, completion, congruence quotients, ultraproducts** (filed §5; T2 for (a), (b), (d); T3 for (c)).
- (a) Every complete measured system maps surjectively, preserving rel, onto a strict complete one.
- (b) Every measured system has a rel-preserving morphism into a strict complete system, with dense image in each Sub_N(ι). It has the universal property of the filed text for morphisms that scale rel by a constant c ≥ 0.
- (c) Every congruence preorder is the kernel preorder of a surjective morphism.
- (d) Ultraproducts, under the filed countable-intersection hypothesis on the ultrafilter:
  - of measured systems;
  - of continuous rank lattices of bounded total rank, modulo "rd → 0 along 𝒰";
  - of finite-mass systems of bounded mass, with rank the 𝒰-limit.

Locators: SS/MeasuredSystems/SurjectiveIff.lean (statement of (c)), with the construction in ElimInr.lean and DepthConj.lean; Congr.lean (rel = 0 is a congruence preorder; the separation (a); the universal property in (b)); WittVector.lean (completion); OverValuationCondition.lean, SymPartialSups.lean, UltrafilterSubmoduleSystemProduct.lean, ProductSubmodules.lean, SubApp.lean; P/MetricUltralimits/UltraproductsAndIdempotents/TransitionMap.lean; SS/FiniteMassSystems/AppUltrafilter.lean.

**T6. Constructions of finite-mass systems** (filed §6; T2). The parts are as filed:
- (a) rank-preserving morphisms preserve rel, are injective and commute with arbitrary joins and meets;
- (b) finite products;
- (c) the sub-quotient A/B of a strict complete system with rel(A, B) < ∞, of mass rel(A, B), whose one-coordinate lattice is the interval [B, A];
- (d) lax morphisms;
- (e) the graded system gr_C(M) of a finite chain, the lax morphism M → gr_C(M), and the rank-preserving morphism from the product of the c_j/c_(j+1);
- (f) the rd-closure of a generated family is a finite-mass system;
- (g) actions by rank-preserving morphisms.

Locators: SS/MeasuredSystems/FiniteMassSubmoduleSystemSub.lean, ProductSubmodules.lean; SS/FiniteMassSystems/FiniteMassSubmoduleSystemLaxHom.lean, ComapSubmodule2.lean, GenClosure.lean, IccSub.lean; P/MetricUltralimits/QuotientAndGradedSystems/SubBot.lean.

**T7. Coordinate algebra** (filed §7; T2). E(M) is the set of R-endomorphisms of W whose graph lies in Sub(2). It is an R-subalgebra.
- (a) Complementary A, B ∈ Sub(1) give a unique idempotent of E(M).
- (b) In a finite-mass system:
  - ρ(f) = rank(f(W)) is subadditive, satisfies ρ(fg) ≤ min(ρ(f), ρ(g)), and vanishes only at 0;
  - E(M) is complete for ρ(f − g);
  - a distinguished Γ ⊆ W² with first projection W and rank(Γ) = mass is a graph.

Locators: SS/MeasuredSystems/KillScalar.lean; SS/FiniteMassSystems/FinrankLeMinpoly.lean, ExistsLimSig.lean.

**T8. Independent families** (filed §8; T1; generalised by G1). In a finite-mass system over any commutative ring, sets 𝒰, 𝒰′ of one-coordinate distinguished subspaces are independent if rank(S ⊠ T) = rank(S)·rank(T) for all S generated by 𝒰 and T generated by 𝒰′.
- (a) Independence of any two families forces W = 0 or mass 1.
- (b) In one coordinate, rank(S ∩ T) = rank(S)·rank(T).

Check: over a field, V ⊗ V′ with normalised dimension, and the families {A ⊗ V′} and {V ⊗ B}. Locators: P/Framework/BinaryFormFiltrations/LocalConditionsAtPoints/Indep.lean; BinaryGaussianModel.lean.

### L² filtrations

**T9. L² filtrations and their operations** (filed §9; T1). An L² filtration of a continuous rank lattice L is a map x : ℝ → L that is decreasing and left-continuous (x_a = ⨅_(b<a) x_b), with ⨆ x_a = ⊤ and ⨅ x_a = ⊥. It also satisfies the integrability conditions:
- a ↦ a·val(x_a) is integrable on (0, ∞);
- a ↦ a·(val(⊤) − val(x_a)) is integrable on (−∞, 0).

The levelwise order is as filed. Each of the following is an L² filtration:
- const_c and the one-step 1_S;
- shift, dilation, truncation and discretisation;
- φ∘x for increasing φ of linear growth;
- the interval filtration;
- the image under a monotone map between continuous rank lattices with f(⊤) = ⊤, f(⊥) = ⊥ and val-increments bounded by C times those of the source. This includes U ↦ U^ι with C = card(ι).

Dilation, truncation and discretisation are φ∘x for the stated φ. Check: the level sets {X ≥ a} of a square-integrable random variable. Locators: SS/L2Filtrations/L2Filtration.lean, CompStep.lean, AntiIoiSubsetIoi.lean, CellGt.lean, IsClosedMembership.lean, AddIdentity.lean.

**T10. The joint rank measure** (filed §10; T1). For L² filtrations x, y there is a unique finite Borel measure ν_(x,y) on ℝ² with ν_(x,y)([a, ∞) × [b, ∞)) = val(x_a ⊓ y_b) for all a, b. Its properties, as filed:
- its total mass is val(⊤);
- its marginals are the rank measures μ_x, μ_y, where μ_x([a, ∞)) = val(x_a);
- it is symmetric under swapping;
- ν_(x,x) is μ_x on the diagonal;
- ν_(x,y)([a, ∞) × (−∞, b)) = rel(x_a, y_b);
- the formula for products of upper sets.

Write m(x) = ∫ a dμ_x and M(x, y) = ∫ st dν_(x,y). Route lead: Mathlib's `ProbabilityTheory.IsMeasurableRatCDF` and `ProbabilityTheory.stieltjesOfMeasurableRat`, with the CDF-to-kernel construction (Mathlib/Probability/Kernel/Disintegration/MeasurableStieltjes.lean, CDFToKernel.lean), build a kernel from a measurable rational-indexed family of distribution functions. Applied to q ↦ dm_q/dμ_x, after passing to complements and right limits, this may replace the filed hand-made coupling Y(s, u) = sup{q : …}. Locators: SS/L2Filtrations/JointRankMeasure.lean, Slice.lean, ComapAlgebraMap.lean, MemLpGtMeasure.lean, PowEqMeasure.lean, StepEqIndicator.lean.

**T11. Distance and moments** (filed §11; T1). Put I(x, y, r) = ∫ rel(x_a, y_(a−r)) da and d(x, y)² = 2∫_0^∞ (I(x, y, r) + I(y, x, r)) dr.
- (a) I(x, y, r) = ∫ max(s − t − r, 0) dν_(x,y) for r ≥ 0, and d(x, y)² = ∫ (s − t)² dν_(x,y). Hence M(x, x) = ∫ a² dμ_x < ∞ and d² = M(x, x) + M(y, y) − 2M(x, y).
- (b) ∫ rd(x_a, y_a) da = ∫ abs(s − t) dν_(x,y) ≤ val(⊤)^(1/2)·d(x, y).

Locators: SS/L2Filtrations/StrictMonoGtStep.lean, MixedMoment.lean, IntOfRealOfNonpos.lean, DistIdentity.lean.

**T12. Completeness and density** (filed §12; T1).
- (a) d is a metric.
- (b) d is complete.
- (c) Finite-step filtrations with values in any dense ⊔-closed 𝒮 containing ⊥ and ⊤ are dense. Every x is a limit of finite-step filtrations whose values are ⊤, ⊥ or values of x.
- (d) Convergence in d gives levelwise rd-convergence almost everywhere along a subsequence.
- (e) The levelwise order is closed, and "all values in a closed 𝒮" is closed.
- (f) ν_(φ∘x, ψ∘x) is the image of μ_x under s ↦ (φ(s), ψ(s)).

Locators: SS/L2Filtrations/StrictMonoGtStep.lean, TendstoGtAtTop.lean, NormLePow.lean, IsClosedMembership.lean, IsClosedBound.lean, IntOfRealOfNonpos.lean; SS/FiniteMassSystems/LowStepFtopData.lean.

**T13. Convolution** (filed §13; T1; (b) generalised by G2). Define (x ∗ y)_c = ⨅_(c′<c) ⨆_b (x_b ⊓ y_(c′−b)).
- (a) x ∗ y is an L² filtration. μ_(x∗y) is the image of ν_(x,y) under (s, t) ↦ s + t, and ν_(x, x∗y) is its image under (s, t) ↦ (s, s + t).
- (b) The algebraic identities:
  - commutativity, and x ∗ const_c = shift_c(x);
  - m(x ∗ y) = m(x) + m(y), and m(shift_c(x)) = m(x) + c·val(⊤);
  - monotonicity in both arguments;
  - the centring of G2.

Check: X + Y in the measure algebra. Locators: SS/L2Filtrations/CompStep.lean, IsClosedMembership.lean, MulMemOfReal.lean, AddIdentity.lean, JointRankMeasure.lean.

**T14. Supermodularity and superadditivity** (filed §14; T1; (b) generalised by G3). ID_deg is as filed.
- (a) S ↦ M(z, 1_S) is supermodular for every z. The layer-cake identities hold:
  - M(1_S, x) and M(1_⊤, x) = m(x);
  - M(z, x) = ID_deg(z) for deg = M(1_·, x);
  - d(1_S, 1_T)² = rd(S, T), and the Hölder-type bound;
  - monotonicity in x;
  - x ≤ y and m(y) ≤ m(x) imply x = y.
- (b) Let P be a sublattice and deg supermodular on P with deg(⊥) = 0. For finite-step x, y with values in P, ID_deg(x) + ID_deg(y) ≤ ID_deg(x ∗ y), and x ∗ y has values in P.
- (c) M(z, x) + M(z, y) ≤ M(z, x ∗ y) for finite-step x, y and every z.

Locators: SS/FiniteMassSystems/ShiftIsCompl.lean; SS/L2Filtrations/ProdIdentity.lean, FramePre.lean, DisjointUnion.lean, MixedMoment.lean, IsClosedMembership.lean, DegIdentityTopIdentityGt.lean.

## Suppliers

- **Mathlib** (pinned): the items listed under Scope, plus Mathlib/Probability/Kernel/Disintegration as a route lead for T10.
- **Tau Ceti** (pinned): `TauCeti.FiniteMeasuredSets` (T1 Check) and `TauCeti.IsSubmodular` (optional for T14).
- **Roadmaps:** none required. Optional, for Checks only: VonNeumannAlgebras V5.LatticeFinite (T1 Check, finite factors; on main, earlier in the merge order). References that are not inputs: MatroidOptimization §§4.2–4.3 and CooperativeGames §2.3 (T14(b)).

## Consumers

- **ContinuousRankLatticesAndFiltrationsPartII** (target #36760). It cites filed §§6(a), 6(g), 9, 10, 11(a), 12(f), 13, 13(a), 14(a), 14(c) and "§§1–14".
- **Unfiled later roadmaps of the family**, as the filed text lists them: lattice systems with a real shift and places; the realisation of matrix rank functionals by submodule systems; entropy profiles and Gaussian models; arithmetic Gaussian geometries and Arakelov degrees; heights of filtered binary forms. They will state their objects as submodule systems and L² filtrations.
- **Possible citers on main:** VonNeumannAlgebras Layer 5, since finite factors give continuous rank lattices.

## Sources

| Key | Work | Locators | Licence, status | Used for |
| --- | --- | --- | --- | --- |
| AAC26 | Readable edition of the Alpöge–Anonymous–Claude Lean proofs (L. Alpöge; edition A. V. Sutherland), repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd | the 59 files named per target above | Apache-2.0, author-page (the edition author's own repository), certified | definitions; routes of T5–T7 (T2/T3 parts) |
| Li21 | H. Li, *Bivariant and extended Sylvester rank functions*, J. Lond. Math. Soc. 103 (2021), arXiv 1901.07158v2 | Definitions 2.1–2.3, Theorem 2.4, Definition 3.1, Theorem 3.3 (arXiv v2 numbering) | open-repository, certified | comparison for T4 |
| Loc10 | A. Lochmann, *Irreducible Elements in Metric Lattices*, arXiv 1005.5155v1 | Definition 3, Lemma 4 | open-repository, certified | comparison for T1 |

All three are recorded in the package's `sources.toml`; no text is missing. AAC26 is unrefereed machine-written Lean, but its README reports checking by independent checkers, and none of the 59 files read contains `sorry` or an axiom. The roadmap restates its definitions in its own words, cites its files only as locators, and reuses none of its machine-made identifiers. Birkhoff's *Lattice Theory* (Theorem X.1, §X.2, the classical source of T1(a)–(b)) has no legal copy reachable by the service, since ams.org refuses it. No route depends on it, so it is neither cited nor requested.

## Risks

- **T5(c) has status T3.** The congruence-quotient construction is a syntactic model over finitely supported functions (AAC26 ElimInr.lean, DepthConj.lean), with no outline in the filed text. The design has to read and outline it, or keep it T3 with an exact locator. T5(a) depends on it, through rel(A, B) = 0, and so do T5(b) and T5(d) through (a). This is the largest single piece of work.
- **T6(e) and T7 are T2 with parts not outlined:** the compatibility of the graded system, completeness of E(M) and the graph criterion. Expect the design to split them into several targets with routes taken from the AAC26 files.
- **T10 coupling.** Mathlib has no two-variable Stieltjes measure, so the existence half needs the coupling or the Mathlib kernel construction named above. Left- versus right-continuity conventions, survival versus distribution functions, are where it can go wrong.
- **Acceptance test.** `Suggested.lean` may contain no sorry'd data. So the joint rank measure, the metric instance on L² filtrations and the convolution as an L² filtration cannot be sorry'd definitions or instances. The headlines should be stated as existence and uniqueness (∃! ν), as metric and Cauchy-completeness statements about the explicit function d, and with a predicate "is an L² filtration" on functions ℝ → L, which the convolution formula is proved to satisfy.
- **Universes.** Sub is a family indexed by all finite types ι : Type, as in AAC26. A structure quantifying over types is fine in Lean, but morphisms and ultraproducts across universes need care.
- **Numbering drift.** Part II will be triaged against the filed numbers. A design that renumbers must publish the translation table (see Numbering).
- No foundation far above the library is needed. Everything is lattice theory, linear algebra over a commutative ring, and measure theory on ℝ and ℝ² in Mathlib.
