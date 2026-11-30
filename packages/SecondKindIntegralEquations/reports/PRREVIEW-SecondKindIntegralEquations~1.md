# Review of SecondKindIntegralEquations (pull request #3257 at 6b7e81c)

**Verdict:** needs changes

**Summary.** Changes are needed, all of them small: no stated theorem was found false, but the text asserts three false things beside its results (the proof route of the Fredholm theorems in §2.1, a Check in §3.2, and a sentence of the Summary), and §1.1 states as its own a fact that the BanachAlgebras roadmap on main already plans. There are four small corrections and one format note. None of the locators into the four cited books could be checked, because no legal copy was readable; that and the author's own prior formalization are left to the human reviewers.

## R01 (P2) — The route of §2.1 asks for biorthogonal bases of the two nullspaces, and these need not exist

An implementer who follows the route is stuck at its first step. The route (README line 176) says: "Choose bases of the two nullspaces biorthogonal for the pairing, which exists by nondegeneracy". Take X = Y = 𝕜² with the dot product, I − A = [[0, 1], [0, 0]] (so A = [[1, −1], [0, 1]]) and B the transpose of A. Then N(I − A) = span e₁ and N(I − B) = span e₂, and P(e₁, e₂) = 0: the two nullspaces are orthogonal to each other, so no basis of one is biorthogonal to a basis of the other.

What nondegeneracy gives is different: for a basis φ₁, …, φₘ of N(I − A) there are elements a₁, …, aₘ of Y (not of N(I − B)) with P(φᵢ, aₖ) = δᵢₖ, and likewise b₁, …, bₙ in X for a basis ψ₁, …, ψₙ of N(I − B). The finite-rank modification is then built from the aᵢ and bᵢ. Rewriting the sentence that way makes the route true; the three statements of §2.1 are unaffected.

## R02 (P2) — The first Check of §3.2 is false for negative s

The Check (line 268) says that in 𝕜 the bound "equals (1 − a + s)/((1 − s)(1 + s − a)) = 1/(1 − s), the exact value, whenever 1 + s − a > 0". With norms in place the bound of the theorem is (|1 − a| + |s|)/(|1 − a| − |s − a||s|). At a = 0, s = −1/2 one has 1 + s − a = 1/2 > 0 and q = 1/4 < 1, the bound is (1 + 1/2)/(1 − 1/4) = 2, and the exact value is 1/(1 − s) = 2/3. So the bound is not the exact value there.

The identity needs 1 − a > 0, s ≥ 0 and s ≥ a (and then q < 1 is s < 1). Replacing the condition by "whenever a < 1 and max(a, 0) ≤ s < 1" makes the Check true; the numerical instance a = 1/2, s = 3/5 (q = 0.12, bound 2.5 = 1/(1 − s)) is correct as it stands.

## R03 (P2) — That 0 is a spectral value of a compact operator in infinite dimension is already planned by BanachAlgebras §8.1, which also owns the finiteness and countability that §1.1 attributes to Tau Ceti

Two roadmaps would own the same fact. §1.1 says that Tau Ceti proves, "in its module on the spectrum of compact operators", the finiteness of the spectral values of modulus at least ε and the countability of the spectrum, and that "this subsection adds the two facts about the point 0" (lines 87–92); the Scope lists "the point 0 in the spectrum of a compact operator" as owned here (line 524) and the finiteness and countability as Tau Ceti's (lines 537–539). At the pinned Tau Ceti there is no such module: the files under `TauCeti/Analysis/Normed/Operator/Compact/` are `Adjoint`, `Basic`, `Decomposition`, `Eigenspace`, `Estimate`, `FiniteRank`, `NullSequence` and `RieszTheory`, and none states finiteness or countability of the spectrum. The owner is BanachAlgebras §8.1 on main (`TauCetiRoadmap/BanachAlgebras/README.md`, lines 1860–1866): over every RCLike field on a complete normed space, finitely many eigenvalues of modulus ≥ ε, countable nonzero spectrum, and "in infinite dimension 0 is in the spectrum"; its Check at line 1882 is the ℓ² diagonal example that §1.1 also uses.

The smallest change: in §1.1 and in the Scope, cite BanachAlgebras §8.1 for the finiteness, the countability and 0 ∈ σ(A) on Banach spaces. If `IsCompactOperator.zero_mem_spectrum` is kept, say in one clause how it differs (it assumes no completeness) and move it out of "Owned here"; otherwise drop it and cite. The first headline of §1.1 (a compact operator on an infinite-dimensional space is not bounded below) is not in BanachAlgebras and stays.

## R04 (P2) — "Its operators never converge in norm" is false in the generality the roadmap adopts

The Summary (line 11) says of the Nyström method that "its operators never converge in norm". The Conventions admit every finite Borel measure, a Dirac mass included, and the roadmap's own Check in §5.1 (line 363) gives Aₙ = A for the Dirac mass and the one-point rule; the theorem of §5.1 proves ‖A − Aₙ‖ ≥ ‖A‖ only for a measure without atoms (and for A = 0 this is no obstruction). Writing "for a measure without atoms and A ≠ 0 its operators do not converge in norm" states what §5.1 proves.

## C01 — Two more Tau Ceti modules that the README describes are not in the pinned library

A reader who looks for them finds nothing. §4.1 (lines 284–285) says Tau Ceti proves ‖K − PₙK‖ → 0 "for bounded families of operators converging pointwise to 0 (its module on strong convergence and compact operators)"; the Scope (lines 558–559) refers to "Tau Ceti's module on Volterra transforms of continuous paths" with a kernel K(s) and an explicit inverse. At the pin no file treats strong convergence composed with compact operators, and the only Volterra object is `ContinuousMap.intervalIntegralOperator` (`TauCeti/Analysis/Calculus/ContinuousMap.lean`, line 118), plain integration with no kernel and no inverse. Name the declarations and their modules if they exist at the pin, or remove the two sentences. If §4.1's statement is in the library, it becomes a citation in the supplier contracts and not a target.

## C02 — Two supplier contracts give hypotheses the pinned declarations do not have

§1.1 (line 90) says Mathlib proves the eigenvalue alternative "on any normed space", and the contract (line 582) says "on normed spaces"; `IsCompactOperator.hasEigenvalue_or_mem_resolventSet` and `IsCompactOperator.hasEigenvalue_iff_mem_spectrum` stand under `variable [CompleteSpace X]` (`Mathlib/Analysis/Normed/Operator/Compact/FredholmAlternative.lean`, line 157). The contract for `TauCeti.isFredholm_one_sub` (line 572) says "over a complete nontrivially normed field"; the declaration also assumes `IsRCLikeNormedField 𝕜` (`TauCeti/Analysis/Fredholm/CompactPerturbation.lean`, line 59). Every use in the roadmap is on a Banach space over an RCLike field, so nothing breaks; the two descriptions should say "on Banach spaces" and "over an RCLike field".

## C03 — The description lists QuadratureRulesAndPeanoKernels as an open supplier, and it is on main

The description says "Suppliers, open PRs: QuadratureRulesAndPeanoKernels (#3216)", and names ConditioningAndPerturbation by a pull-request number as well; both roadmaps are on main now, with §4.1 (the convergence criterion, `tendsto_rule_iff`) and §1.1 (perturbed linear systems) as cited. The right text: both under "Suppliers, on main" and "Scope boundaries" without numbers. The description's sentence on "Tau Ceti's spectrum of compact operators on Banach spaces (finite away from 0, countable)" changes with R03.

## C04 — The Scope does not name the Volterra existence theorem of AsymptoticExpansions §10.1

AsymptoticExpansions on main (§10.1, `exists_volterra_solution`) states existence, uniqueness and a bound for h(x) = ∫ₓᵇ K(x, v)(J(v) + ψ(v)h(v)) dv under a separable kernel bound on an open, possibly infinite interval. It is a different statement from §6.1 (no free continuous right-hand side, no resolvent kernel), so nothing is duplicated, but a reader of "Not owned" should find the boundary. One line there would do.

## N01 — §4.3 does not say a < b, which the Lean statements assume

`tendsto_pwLinearInterpolation` and `pwLinear_collocation_tendsto` take `a < b`; the README says "meshes of [a, b]". With a = b and no cell the predicate `IsPiecewiseLinearInterpolation` holds for every operator, so the hypothesis matters; say it in §4.3.

## Questions for the author

- Are the Tau Ceti modules of R03 and C01 in a commit later than the pinned one (2fd255d)? I searched only the pin, as the roadmap is stated against it.
- Does Brunner's Theorem 6.2.9 give the bound C·N^(−min(μ, m)) for every μ ≥ 1 − α, as §7.3 states, or only for the two cases r = 1 and r ≥ m/(1 − α)? The mathematics is the standard graded-mesh estimate and my recomputation agrees with it (orders 0.48, 0.74, 2.00), but I could not read the book.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 not bounded below; 0 ∈ σ | 𝕜² identity; ℓ² diag 1/(n+1); C ≤ 0 | identity: C = 1, σ = {1}; diag: σ = {1/(n+1)} ∪ {0}; C ≤ 0 forces X = 0 | true; second proved in file | R03 (ownership) |
| 1.2 norm formula, compactness | G = ∅; Dirac at p; k ≡ 1 on [0,1] | ∅: both sides 0 (`iSup` over empty is 0); Dirac: sup‖k(·,p)‖; k ≡ 1: ‖A‖ = 1 | true | none |
| 1.3 weakly singular | m = 0; α > m; M < 0; \|x−y\|^(−1/2), \|x−y\|^(−1) | m = 0: point mass, rank ≤ 1; section integral 2(√x+√(1−x)), max 2√2; α = 0 diverges | true | none |
| 2.1 Fredholm theorems | zero pairing; Jordan block on 𝕜² | zero pairing: dims 0 and 1; Jordan block: nullspaces e₁, e₂, P(e₁,e₂) = 0, dims 1 = 1 | statements true; route sentence false | R01 |
| 2.2 continuous kernels, any finite μ | μ = 0; Dirac at 0 with k ≡ 1 and k = x | k ≡ 1: nullspaces constants, solvable iff f(0) = 0; k = x: B = 0, φ = f + f(0)x | true; support reduction checked | none |
| 3.1 collective compactness | ι empty; rank-one coordinate projections on ℓ² | empty: closure ∅ compact; projections: images contain all eₙ, distance to 0 is 1 | true | none |
| 3.2 perturbation through (S − A)S | scalars a = 1/2, s = 3/5; a = 0, s = −1/2 | B(I−S) = I − (I−A)⁻¹(S−A)S verified; (1/2, 3/5): q = 0.12, bound 2.5 = exact; (0, −1/2): bound 2, exact 2/3 | theorem true; Check false | R02 |
| 3.2 collectively compact approximation | projections of 3.1 with A = 0 | 1 is an eigenvalue of each Aₙ, no I − Aₙ invertible | true | none |
| 4.1 ‖K − PₙK‖ → 0 | ℓ² diagonal, coordinate projections | ‖K − PₙK‖ = 1/(n+1) | true (3.1 with family {K}) | C01 |
| 4.2 projection method | ℝ², K = [[0,½],[½,0]], P onto e₁; λ = 0; ‖λ − PₙK‖ = 0 | x = (2,2), xₙ = (1,0), x − xₙ = (1,2) = (I−PK)⁻¹(0,2); λ = 0 forces Pₙ = I; zero norm: lower bound 0 | true | none |
| 4.3 linear splines | a = b; nodes {0,1}, φ = s(1−s) | a = b, N = 0: predicate vacuous; error 1/4 = h²‖φ″‖/8 | true for a < b | N01 |
| 5.1 Nyström operators | Dirac at p with one-point rule; N = 0; G = ∅ | Dirac: Aₙ = A, ‖A − Aₙ‖ = 0; N = 0: Aₙ = 0, ‖A‖ ≤ ‖A‖ | true with no atoms | R04 |
| 5.2 nodal system, convergence | k = e^(xy)/3, φ ≡ 1, trapezoid n = 8…128 | errors 1.032e-3, 2.569e-4, 6.415e-5, 1.603e-5, 4.008e-6; ratios 1.384, 1.378, 1.376, 1.376, 1.376 | Check reproduced | none |
| 6.1 resolvent kernel | K ≡ λ; T < 0; T = 0 | λ + λ(e^(λ(t−s)) − 1) = λe^(λ(t−s)); T < 0: triangle empty | true | C04 |
| 6.2 weakly singular Volterra | K ≡ ±1, α = 1/2, g ≡ 1 | y = E_½(±√(πt)) = e^(πt) erfc(∓√(πt)); rpow at s = t is one point | true | none |
| 7.1 solvability, order m | c₁ = 0; α = 0; N = 0; K ≡ −1 uniform N = 16, 32 | α = 0: rpow gives 1; system I − h^(1−α)Bᵢ; Gauss 1.98, midpoint 0.98 | true; Check reproduced | none |
| 7.2 moments, superconvergence | Gauss 2, Radau II, midpoint; m = 0; repeated cᵢ | J: (0, 0, 1/180), (0, −1/36, −1/45), (0, 1/12); m = 0: J(0) = 1; orders 4.00, 2.99, 2.00 | true without hypotheses on c | none |
| 7.3 graded meshes | r = 1, 1.5, 4, N = 64, 128; N = 0 | observed orders 0.48, 0.74, 2.00 against min(μ, m) = 0.5, 0.75, 2; step ≤ rT/N | consistent | none |

- Source locators checked against the text: 0 of 55 (all four books unreadable, see below).
- Library declarations opened at the pin: 9 (`TauCeti.isFredholm_one_sub` and `ContinuousLinearMap.index_one_sub_eq_zero` in `TauCeti/Analysis/Fredholm/CompactPerturbation.lean` 64, 151; `NormedRing.norm_inverse_add_le` in `TauCeti/Analysis/Normed/Ring/Units.lean` 62; Mathlib `FredholmAlternative.lean` 165, 222; `Units.add`; `isCompactOperator_id_iff_finiteDimensional`; `FiniteDimensional.of_totallyBounded_nhds_zero`; `NullSingletonClass`).
- Cross-roadmap citations resolved: 9 (QuadratureRulesAndPeanoKernels §4.1, AutomorphicSpectralTheory §0.8, OperatorIdeals OI-B38 and OI-C14, SelfAdjointSpectralTheory §C.8, PDE §4.3, CompactOperators, ConditioningAndPerturbation §1.1, RegularizationOfLinearIllPosedProblems §2.3 at its open head); all exist as cited.
- Automatic checks: all passed. Dependency check output: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: no error, 26 `sorry` warnings and nothing else.
- `#check @name` for all 38 declarations on a copy of the file: every instance binder the README needs is present (completeness of X and Y in Layer 2, of Y in the uniformity lemma, `BorelSpace` and `IsFiniteMeasure` in Layers 1, 2 and 5); nothing changed.
- One-tactic probe (`rfl`, `infer_instance`, `simp`, `simp_all`) on the 26 sorried theorems: none closes. The three proved statements are marked as sanity checks in the file.
- Numerical Checks of §5.2, §7.2 and §7.3 recomputed independently; values in the table.

Overlap check: read RungeKuttaOrderTheoryAndBSeries, ParabolicAndSpectralGalerkinMethods, RegularizationOfLinearIllPosedProblems, GalerkinMethodsAndLagrangeFiniteElements, EigenvalueApproximationAndAdaptiveFiniteElements, QuadratureRulesAndPeanoKernels (the third list is empty). The Pólya–Steklov criterion: owner QuadratureRulesAndPeanoKernels §4.1, cited. The orthogonality integrals ∫τ^q∏(τ − cᵢ): a hypothesis in RungeKuttaOrderTheoryAndBSeries §6.4 and `collocationMoment` here, no theorem in common. Closed range of compact operators: RegularizationOfLinearIllPosedProblems §2.3, not stated here. Outside the lists: 0 ∈ σ of a compact operator, owner BanachAlgebras §8.1 (R03); AsymptoticExpansions §10.1 (C04).

Source independence: 0 passages compared with 0 sources, because none of the four books could be read; largest share Kress, 29 of 55 locators; contents compared with Kress only through the chapter numbers in the README's own locators (Layer 1 ↔ Ch. 2 and 3, Layer 2 ↔ Ch. 4, Layer 3 ↔ Ch. 10, Layer 4 ↔ Ch. 13, Layer 5 ↔ Ch. 12, Layers 6–7 ↔ Brunner Ch. 2 and 6): not a run in the same order, chapters 5–9, 11, 14 onward unused, other sources interleaved; wording and section-level arrangement not tested.

Research link: Layers 3–5 are the collectively compact and projection theory that Kress (2014) and Atkinson (1997) apply to boundary integral equations, named in the README as the downstream consumer; Layer 7 is the Volterra collocation theory of Brunner (2004). Rests on the README's Summary, Downstream consumers and References; the sources were not read.

## Not verifiable

- Every locator into Kress, *Linear Integral Equations* (3rd ed., 2014), including all fifteen sampled targets that cite it: the sources service resolved the DOI only to the publisher's paywalled page.
- Every locator into Atkinson (1997) and Brunner (2004): the DOIs lead to the Cambridge University Press landing pages, which are in no open class; no other legal copy was found.
- Every locator into Atkinson–Han (3rd ed., 2009): paywalled publisher.
- Whether Kress's Theorems 2.26, 2.29, 4.15–4.17, 10.9–10.12, 12.7–12.8, 13.10 and 13.14 carry these numbers and pages in the third edition, and whether Brunner's Theorems 2.2.6 and 6.2.9 state the hypotheses as used in §§7.2 and 7.3: not checked for the same reason.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kress (2014) has the largest share of the locators (29 of 55); neither its text nor its table of contents could be read, so wording and section-level arrangement were not compared with it, nor with the other three books.
- **Licence.** The README's "Prior formalization" section says the author's own repository lean-NASC (Apache-2.0, `NASC/IntegralEquations.lean`, commit 92a6dba) states these targets; I did not open it to compare names and statements with `Suggested.lean`.
