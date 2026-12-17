<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37550#issuecomment-7817175012 -->
Review (claude) of c154077

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. The headline notions (seed model, represented and power-invariant Gaussian model, Gaussian geometry, the representation theorem) are carried only by AAC26, a GitHub repository of machine-written Lean files, unrefereed by the README's own description; no refereed source found in the README or the manifest. The field is mathematics (probability on rank lattices). Only the central limit theorem of Layer 1 has refereed literature behind it.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 23 passages compared with 1 source, none shared (the source is Lean code without prose; no identifier or field name of it is used); largest share AAC26, 98 of 98 locators; contents compared with AAC26's folders: independent (every layer from 3 on draws on two or three of its six folders, and Layers 1–2 and 9–11 interleave them in dependency order).

**Research link:** none found — the README names no published result that states or uses its targets. Its only source is AAC26, an unrefereed machine-written Lean development. Layer 1 is a corollary of the Lindeberg–Feller theorem (MathematicalStatisticsAsymptotic 1.2, van der Vaart, Prop. 2.27 as cited there).

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every target rests on one unrefereed, machine-written Lean repository; no refereed source states seed models, Gaussian geometries or the representation theorem. The package is accepted: I found no false statement, no missing hypothesis and no supplier defect, `Suggested.lean` elaborates with `sorry` as its only warning, and the nine headline statements compose as the README says they do. There are three small corrections and three format notes, none blocking; the scope question is for the maintainers and is set out in the last section.

## C01 — The module docstring of `Suggested.lean` says the supplier definitions are restated from the suppliers' companion files with the same bodies, and five of them have no counterpart there

A reader who wants to compare `SubspaceWord`, `SubspaceWord.wordValue`, `generatedFamily`, `IsRankDense` and `IsRankPreservingAction` with "the companion file" of RealisationOfMatrixRankFunctionals or ContinuousRankLatticesAndFiltrations finds nothing: those files declare no word type, no generated family and no action. I compared every definition of this file with the companion files at their heads. The 37 it shares with EntropyProfilesAndGaussianModels have identical bodies, and so have `relRank`, `IsSquareIntegrableFiltration`, `filtrationDist`, `supConv`, `matrixAct`, `IsSubmoduleSystem`, `IsSystemHom`, `IsMeasuredSystem`, `IsFiniteMassSystem`, `constFiltration`, `filtrationDilation` and `colSpan` against their suppliers. The five above are this file's own encodings of RealisationOfMatrixRankFunctionals 2.1 and ContinuousRankLatticesAndFiltrations 9.4, 12.5 and 12.1. They are faithful (the generated family is the intersection of all submodule systems containing the generators, which is 9.4's least family), so no statement changes.

The README's Conventions already draw the line correctly ("the base notions that the base states in prose only are given there too"). The smallest change is one sentence in the module docstring, in the first bullet of its conventions: say that words, their values, generated families, density and rank-preserving actions are defined here from the cited sections, since the suppliers' companion files do not declare them.

## C02 — Layer 6 states the closed-system realisation that two open suppliers place in a roadmap that does not exist

RealisationOfMatrixRankFunctionals (Scope and ownership, the list of what is outside it) and LatticeSystemsWithRealScalingAndPlaces (Scope and ownership, "Not here") both say that the realisation of shift-preorder functionals by closed systems is planned for RealisationOfMatrixRankFunctionalsPartII. That roadmap is neither on main, nor an open pull request, nor a package. This README states the realisation in 6.2–6.3 and the scalar laws in 6.5, and says in the opening of Layer 6 and in its own Scope that the layer "belongs with" that planned roadmap. A reader of the three texts cannot tell which one to cite for the closed-system realisation today.

The placement itself is right: the statement is needed by 7.2, its natural owner is not written, and the layer uses only the base and the suppliers. What is missing is one sentence, in the Scope paragraph on Layer 6: until a second part of RealisationOfMatrixRankFunctionals exists, 6.1–6.5 are the statements of record, and that roadmap, when written, cites them or takes them over under their ids. Nothing else needs to change.

## C03 — The two Checks of 8.2 hold for every bound with a nonnegative right side, so they cannot tell the Lipschitz constant from any other

Both Checks (equal systems; two identity systems with the same shifts) have left side 0. A bound with d² in place of d, or with any constant, passes them. One that could fail: f = J, s = T(x, zero, 0) and s′ = T(zero, zero, 0). By pair, J(s) = G(‖x‖, 0) = ‖x‖/√(2π) ≈ 0.399‖x‖ and J(s′) = G(0, 0) = 0, while the right side is d(F x, const_0) + 0 = ‖x‖ by 8.1(b). The bound holds, 0.399‖x‖ ≤ ‖x‖, and a constant 1/3 in front of the distances would fail it.

## N01 — Forty-six definitions of `Suggested.lean` are not named in the README

The Conventions name the restated definitions by example ("such as"), so `IsSquareIntegrableFiltration`, `supConv`, `colRankIntegral`, `gaussianExcess` and the others cannot be matched from the prose. A list of the names beside the sections they restate would close the gap.

## N02 — The Check of 2.2 compares with h(1/4) ≈ 0.562, and the route's bound at the same data is 0.735

Both are true: 0.562 is the bound of EntropyAndSourceCoding 1.3 with log(2 − 1) = 0, and the route's h(δ) + δ·log #Ω_I is 0.562 + 0.173. Saying which of the two the Check uses would spare a reader the recomputation.

## N03 — Source locators are files

Each statement cites the file that holds it, and the source's identifiers are deliberately not used. Where one file carries several items (8.1's five items in one file, 5.1–5.5 in another), a word on which item is the file's last or first statement would help; this is an offer, not a request.

## Questions for the author

- The input lemma of 4.2 is named as the step that carries the difficulty, with no route. In the source its one-step case is the bound d(F(F(Y)), F(F(Y′))) ≤ e_I(Y, Y′) for seed models, the argument of 5.4(a), followed by an induction on the number of breakpoints. Is that the route you intend? If so, a sentence would give an implementer a start. I did not check the induction.
- Is the Conventions sentence that Layers 3–4 "apply verbatim" over every commutative ℚ-algebra meant as a target? No statement or Check uses it, and I did not verify it.

## Verified sound

**Elaboration.** `Suggested.lean` elaborates from the content repository with nine `declaration uses 'sorry'` warnings and nothing else. It has no `set_option`, no `variable` or `include` line (every binder is in its declaration's own signature, so the comparison of elaborated types with the README found nothing lost), no sorried data, a docstring on every declaration, and only `Mathlib.*` and `TauCeti.*` imports.

**One-tactic probe, all nine theorems.** On a copy of the file each `sorry` was replaced by `first | rfl | infer_instance | simp | trivial | exact?`. None closed: eight ended in "`exact?` could not close the goal", one in a timeout. No declaration restates a definition, mirrors a Check or treats a boundary case. All 76 definitions are used by a headline statement.

**Headline theorems.** The README's summary names four: the representation theorem (7.2, `Alphabet.exists_isRepresentation`), rigidity (8.3–8.5, three statements), the weighted central limit theorem (1.2, `tendsto_integral_weightedLaw`) and the existence chain (4.3, 9.5, 11.4, 11.5, four statements). All nine are stated; the module docstring names none as not statable, correctly. Every backticked name the README gives as this roadmap's own is declared in the file.

**Downstream use.** The statements were taken from the README's summary and its Downstream consumers section.

- Downstream use: a binary seed model yields a Gaussian geometry over ℚ on the mixed alphabet, 7 clauses: binary seed model → 3.1 (`Alphabet.IsSeedModel` on `Alphabet.binary`), a hypothesis that no roadmap constructs, as the Scope section says; countable alphabet → 4.3; represented model → 9.1, 9.5; power-invariant model → 11.4; Gaussian geometry with its action → 5.1, 11.5; finite-mass system of mass 1 → ContinuousRankLatticesAndFiltrations 10.1; L² filtration → ContinuousRankLatticesAndFiltrations 3.1. Written after the last declaration of a copy of the file and proved from the four headline statements in five lines (`obtain` from 4.3 at `Alphabet.mixed`, then 9.5, 11.4, 11.5); it needed one instance, `Countable (ℕ × ℕ)` for the coordinates of the mixed alphabet, and no hypothesis the README lacks.
- Downstream use: a functional with CA, pair, scale and unit is represented by a step-generated system carrying an action of 𝒢, 5 clauses: closure conditions → base 8.5; CA, pair, scale, unit → base 8.3, 8.4; representing pair → 3.1, 7.2; generated up to closure → ContinuousRankLatticesAndFiltrations 12.5 (`IsRankDense`); action by rank-preserving morphisms → ContinuousRankLatticesAndFiltrations 12.1 and 8.5. Proved in the same copy from 7.2 and 8.5 in three lines; the output of 7.2 is exactly the input of 8.5.
- Downstream use: weighted central limit theorem, 5 clauses: E → Mathlib inner product spaces; centred μ with second moment → `MeasureTheory.MemLp`; Gaussian limit → `ProbabilityTheory.IsGaussian`, `ProbabilityTheory.covarianceBilin`; weighted law → 1.1 (`weightedLaw`); f continuous of quadratic growth → stated in the signature.

**Adversarial table.** Values are those I computed.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 weighted law | w = (1/√2, 1/√2), μ Rademacher | atoms −√2, 0, √2 with masses 1/4, 1/2, 1/4; variance (2+2)/4 = 1 = Var μ; Σ w² = 1 | holds | none |
| 1.2 weighted CLT (Lean) | empty index type; one weight; density ∝ (1+abs z)^(−4) | empty: Σ w² = 0 ≠ 1, excluded by `hw₁`; one weight: μ_w = μ, excluded in the limit by `hvan`; cubic test function: ∫ abs(z)³ = ∞ at every i, so quadratic growth cannot be raised | holds | none |
| 1.3 planar case | Σ₁₁ = 0; Σ = [[1,1],[1,1]] | Σ₁₁ = 0 forces Σ₁₂ = 0, p = 0, q = √Σ₂₂, r = 0: p² = 0, pq = 0, q² + r² = Σ₂₂; second: p = q = 1, r = 0, covariance entries 1, 1, 1 | holds | none |
| 2.1 entropy distance | Y = π_({0}), Y′ = π_({1}); Y = π_J, Y′ = ⊤ | √log 2 + √log 2 = 1.665; √(2 log 2) + 0 = 1.177; with the Rokhlin distance ρ: √ρ ≤ e ≤ √(2ρ) since √a + √b ∈ [√(a+b), √(2(a+b))] | holds | none |
| 2.2 inner estimate | the README's A, A′; I = ∅ | H(L′) = h(1/4) = 0.5623, H(L, L′) = (3/2) log 2 = 1.0397, H(L given L′) = 0.4774, H(L′ given L) = 0.3466; I = ∅: Y = ⊤, e = 0 | holds | N02 |
| 4.1 dyadic approximation | s = 2; s = 3 with k = 2, 3 | s = 2: ⌊2d/2^k⌋ is the leading digit; s = 3: letters 0,0,1,2 and 0,0,0,1,1,1,2,2, one disagreement (d₃ = 3) of 8, bound 3/4; c/s inside (d/4, (d+1)/4) only for d = 1, 2 | holds | none |
| 4.2 seed values under approximation | A = A′; T = 0; one step on a chain | A = A′: distance 0; T = 0: the two paths are equal, bound 0; x = F(Y), x′ = F(Y′), Y ≤ Y′: d = e_I·1 = T·ε, equality; scaling by D_ξ multiplies d and T by ξ | holds | question 1 |
| 4.3 limit seed model (Lean) | A = binary; A with no coordinate; sizes above 2^k | A = binary: F′ = F; no coordinate: Ω is a point, every pulled path is zero, F′ ≡ const_0 with p = q = r = 0; letters with no preimage at level k: counts ⌊2^k/s⌋ = 0, covered by (d) | holds | none |
| 5.1 Gaussian geometry | trivial block-copy datum; zero blocks; ϱ = 0; mass 2 | pow_c = Σ_j x_j; zero blocks: both sides F(zero); ϱ = 0: const_0 ∗ F x = F x by left continuity; mass 2: mass ≠ mass², no independent pair | determines its object | none |
| 5.2 action on filtrations | const_c | steps W and 0, fixed by every rank-preserving morphism | holds | none |
| 5.3 norms and the opposite pair | one coordinate of size 2 | log 2 + log 2 − 2 log 2 = 0; pairing −log 2 from base 5.3(c) at x′ = F(π_I) | holds | none |
| 5.4 entropy formulas | independent pair on two binary coordinates | d² = 4 log 2 − 2 log 2 = 1.386 ≤ e² = 4 log 2 = 2.773; comparable case 2H(Y) − H(Y) − H(Y′) = e² | holds | none |
| 5.5 fixed filtrations | the constants | 2(‖z‖² − m²) from base 7.3(b); ε + √2·ε + ε = (2 + √2)ε | holds | none |
| 6.3, 6.4 closed realisations | T = ℝ; identity system; tag-form axioms | r₀((1), x) = max(0, x) = ind(U(max(x, 0))); ind(scale_(−β) o) = β; (r1): −card(ρ)φ + card(ρ)φ = 0; (r2), (r3) recomputed from mono and raise; (r8): r = f(T(x, zero, ϑ)) − ϑ ≤ G(‖x‖, ϑ) → 0 | holds | C02 |
| 6.5 scalar laws | q = 1, t = 0; q = 0 | q = 0: P′ has value β, P has β′ + G(‖x‖, β′) at x′ = zero, so the hypothesis fails and the statement is vacuous there, as the Check says | holds | none |
| 7.2 representation (Lean) | Q = {zero}; functional arbitrary off admissible systems | Q = {zero} satisfies the five closure conditions; J = icr(·, const_0, ·): pair reads max(ϑ, 0) = ϑ + G(0, ϑ); ℚ with F ≡ const_0 represents it, and the least system over ℚ is all subspaces | holds | none |
| 8.1 laws of a representing map | x = x′ = zero; d = 1 | max(s, t+ϑ) = t + ϑ + max(s−t−ϑ, 0); 4∫₀^∞ G(d, ϑ) dϑ = 2E max(dZ, 0)² = d²; G(1, 0) = 0.399 ≤ 1; (e): ξ² + ξ² − 2ξ·ξ = 0 times ‖x‖² | holds | none |
| 8.2 relabelling bound | T(x, zero, 0) against T(zero, zero, 0) | 0.399‖x‖ ≤ ‖x‖ | holds | C03 |
| 8.3 rigidity (Lean) | filter ⊥; pair dropped; F_i(zero) ≠ const_0 | ⊥: trivially true; F ≡ const_0, F_i = const_(−1/i): icr error ≤ card(κ)/i, word (x, 0) has rank 0 against 1; same with F_i(zero) = const_(−1/i) | hypotheses needed, statement holds | none |
| 8.4 equal ranks (Lean) | x′ = x; n = 0; x′ = g·x | tautology; both spans 0; ‖g·x‖ = ‖x‖ gives equal one-step ranks | holds | none |
| 8.5 action (Lean) | g = 1; renaming off the support | φ₁ = id; g·x = x | holds | none |
| 9.3 lift limit | x′ = zero; σ = 0; add | ⟨F(x+x′), F x⟩ ≥ (2‖x‖² + ‖x′‖² − ‖x′‖²)/2 = ‖x‖², so the criterion applies with ‖F(x+x′)‖² = ‖x‖² + ‖x′‖² | holds | none |
| 9.5, 11.4 existence (Lean) | composition with 4.3 and 11.5 | types match with W′, L′ in `Type` on the mixed alphabet | holds | none |
| 10.1 weighted copy sums | one copy; x = x′ | both sides ν; diagonal law of ‖x‖Z, variance Σ w²·‖x‖² | holds | none |
| 10.2 ultralimit functionals | x = x′; common chain | ϑ + G(0, ϑ) = max(ϑ, 0); variance of s − t is d² since both first moments vanish; bound Σ_i ‖T_W x_i‖ = Σ_i ‖x_i‖ | holds | none |
| 10.3 Gaussian law for all pairs | x′ = x; x′ = zero | (p−q)² + r² = p² + q² + r² − 2pq = 0 at p = q, r = 0; q = r = 0 gives the law of (‖x‖Z, 0) | holds | none |
| 11.1 simultaneous transport | one block; equal targets | h = g_p; equal targets contradict injectivity of transport; A_p may meet B_q, and the remainders of U still have equal cardinality | holds | none |
| 11.2 Følner weights | D₂ = {1, 2, 4}; D = {1}; (i!)^i at i = 3 | 1/3 + 2/6 + 4/12 = 1; 2·D₂ ∆ D₂ = {1, 8}, 2 = 2·1; {1, 2}: ratio 2; 216 = 2³·3³ has 16 divisors; Mathlib's `IsFoelner` also asks measurability (ℚ has the discrete σ-algebra) and 0 < count < ∞ (nonempty finite sets) | holds | none |
| 11.3 power invariance | q₀ = 2; trivial datum | index k′q + k < dq, a bijection onto [0, dq); both weights (#D·d·q)^(−1/2); unmatched on the right #D − #(D ∩ qD) = #{d : qd ∉ D} | holds | none |
| 11.5 Gaussian geometry (Lean) | zero family; zero blocks; p < 0 | pow_c of zeros is zero (joins of ⊥, meets of ⊤, q_j ≥ 1); the law of (pZ₁, qZ₁ + rZ₂) depends only on p², pq, q² + r², so a negative p changes nothing | holds | none |

**Consistency of the seed axioms.** The existence chain is conditional on a binary seed model, so I tested the prime-defect axioms for a contradiction on the smallest system where they bite: v = (1 ℓ) with both labels x and shifts (0, ϑ + 1), ϑ ≥ 0. The axioms force Δ_ℓ = max(0, ϑ) = ϑ and J = ϑ + 1, so J − Δ_ℓ = 1; the subgradient of J there is (0, 1), the allocation is w = (0, 1), and E(v, w) = log ℓ. So (star) holds with equality, log ℓ·1 ≤ log ℓ. No contradiction.

**Library declarations opened at the pins.** Tau Ceti: `TauCeti.tendstoInDistribution_sum_of_lindeberg` (`TauCeti/Probability/CentralLimitTheorem/Multivariate.lean`), `TauCeti.exists_setLIntegral_le_of_tendsto_lintegral` and `TauCeti.tendsto_lintegral_of_forall_exists_setLIntegral_le` (`TauCeti/MeasureTheory/Measure/FiniteMeasure/UniformIntegrable.lean`), `TauCeti.labelEntropy`, `TauCeti.condLabelEntropy`, `TauCeti.labelEntropy_pair_eq_add`, `TauCeti.labelEntropy_pair_eq_add_iff_indepFun` (`TauCeti/InformationTheory/LabelEntropy.lean`), and the Rokhlin distance in `TauCeti/Dynamics/Ergodic/MeasureEntropy/FinitePartition.lean`. Mathlib: `ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.IsGaussian`, `ProbabilityTheory.covarianceBilin`, `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `Real.binEntropy`, `Real.binEntropy_continuous`, `Real.continuous_negMulLog`, `Nat.pair_eq_pair`, `Nat.cofinite_eq_atTop`, `Filter.hyperfilter`, `Ultrafilter.of`, `Units.posSubgroup`, `IsFoelner` (four fields, quoted in the row of 11.2), `Rat.instMeasurableSpace` (the discrete σ-algebra). All exist with the statements the README uses. No pinned declaration states any of the nine headlines.

**Duplication and ownership.** Searched by object (seed model, Gaussian geometry, power invariance, entropy distance, vanishing weights, weighted copies) in the roadmaps on main and at the open heads: no other owner. The boundaries the Scope section draws were checked where they name a section: ClassicalErgodicTheory 4.1 (Rokhlin distance), StandardDistributions 7.12 (weighted laws by a density), EntropyAndSourceCoding 1.3 (Fano), MathematicalStatisticsAsymptotic 1.2 (Lindeberg–Feller). The planned consumers (ArithmeticGaussianGeometries, ArakelovDegreesOnArithmeticGaussianGeometries, PrimePowerFiltrationSystems, GaussianModelsFromPlanarPricesPartII, HeightsOfFilteredBinaryForms) exist nowhere, and the README says "planned" each time. No open pull request changes this roadmap, drops an id it cites, or adds the id its Layer 6 carries. The record of the planned supplier statement is a section of this roadmap (6.4, with 6.5(c) for the scalar condition), which is the form the rule asks for when the owner is not on main; the package adds nothing to another roadmap's folder.

Overlap check: read RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, ChannelCoding, EntropyAndSourceCoding, InformationTheoreticCryptography; one shared object, the closed-system realisation of shift-preorder functionals, stated here in Layer 6 and assigned by the first two to a roadmap that does not exist (C02); Fano's inequality stays with EntropyAndSourceCoding.

**Supplier order.** The dependency check printed `depcheck: 39 roadmaps, 133 edges, 0 problem(s)`: no UPWARD or CYCLE line. EntropyProfilesAndGaussianModels is the line before this roadmap in the merge order; the four roadmaps of the same family are earlier and open; MathematicalStatisticsAsymptotic, EntropyAndSourceCoding and ProbabilisticAndMetricNumberTheory are on main. None of the roadmaps that may not be cited is cited. The base roadmap is neither on main nor an open pull request: it is an accepted package on the board, and I read it at the commit that added its README. There is no `gap:` token and no "must provide" line.

**Supplier citations, all 80 items of the `*Needs:*` lines.** Every cited section exists where it is cited, and I read its statement against the use.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EntropyProfilesAndGaussianModels 4.7 | yes (accepted board package) | yes |  |
| 1.2 | MathematicalStatisticsAsymptotic 1.2 | yes (main) | yes | rows over a finite index type per n, singular S allowed; Lean form opened at the pin |
| 1.3 | EntropyProfilesAndGaussianModels 10.1 | yes (accepted board package) | yes |  |
| 2.1 | EntropyProfilesAndGaussianModels 3.1–3.3 | yes (accepted board package) | yes |  |
| 2.1 | ProbabilisticAndMetricNumberTheory 5.1a | yes (main) | yes |  |
| 2.2 | EntropyAndSourceCoding 1.3 | yes (main) | yes | H(X|Y) ≤ h(Pe) + Pe·log(|A|−1), any estimator |
| 3.1 | EntropyProfilesAndGaussianModels 4.1, 7.1, 8.1, 8.4, 9.1, 10.1 | yes (accepted board package) | yes |  |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1, 13.3 | yes (open roadmap, at its head) | yes | 13.3 defines independence through generated families, as the Lean form does |
| 3.1 | RealisationOfMatrixRankFunctionals 1.3 | yes (open roadmap, at its head) | yes |  |
| 3.2 | EntropyProfilesAndGaussianModels 4.2, 5.3, 10.3 | yes (accepted board package) | yes |  |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes (open roadmap, at its head) | yes | 4.1(b) bilinearity; 4.2(a) norm of a box sum; 4.2(f) criterion |
| 3.3 | EntropyProfilesAndGaussianModels 8.3–8.5, 9.5, 9.6, 10.3 | yes (accepted board package) | yes |  |
| 3.4 | EntropyProfilesAndGaussianModels 8.2 | yes (accepted board package) | yes |  |
| 4.1 | EntropyProfilesAndGaussianModels 1.1, 1.2, 4.1 | yes (accepted board package) | yes |  |
| 4.2 | EntropyProfilesAndGaussianModels 5.3, 10.3 | yes (accepted board package) | yes |  |
| 4.2 | ContinuousRankLatticesAndFiltrations 5.1, 5.2 | yes (open roadmap, at its head) | yes |  |
| 4.3 | EntropyProfilesAndGaussianModels 5.3, 8.7, 9.3, 10.1 | yes (accepted board package) | yes |  |
| 4.3 | ContinuousRankLatticesAndFiltrations 4.1, 5.2, 6.2, 13.3 | yes (open roadmap, at its head) | yes |  |
| 4.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes (open roadmap, at its head) | yes |  |
| 4.3 | RealisationOfMatrixRankFunctionals 3.3 | yes (open roadmap, at its head) | yes |  |
| 5.1 | EntropyProfilesAndGaussianModels 2.2, 4.2, 4.6, 10.1, 10.2 | yes (accepted board package) | yes |  |
| 5.1 | ContinuousRankLatticesAndFiltrations 10.1, 12.1 | yes (open roadmap, at its head) | yes |  |
| 5.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes (open roadmap, at its head) | yes |  |
| 5.1 | RealisationOfMatrixRankFunctionals 1.3 | yes (open roadmap, at its head) | yes |  |
| 5.2 | EntropyProfilesAndGaussianModels 4.4 | yes (accepted board package) | yes |  |
| 5.2 | ContinuousRankLatticesAndFiltrations 9.3, 9.4, 12.1 | yes (open roadmap, at its head) | yes |  |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes (open roadmap, at its head) | yes | 8.2(c),(d): isometries preserving joint rank measures, ∗, dilations |
| 5.3 | EntropyProfilesAndGaussianModels 4.5, 5.3, 5.5, 8.5, 10.3 | yes (accepted board package) | yes |  |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2, 9.1, 9.2 | yes (open roadmap, at its head) | yes | 9.2(b),(d): the cancellation set and its stability under ∗ |
| 5.4 | EntropyProfilesAndGaussianModels 2.3, 3.3, 4.5, 4.7, 5.3 | yes (accepted board package) | yes |  |
| 5.5 | EntropyProfilesAndGaussianModels 2.4, 7.1, 7.3 | yes (accepted board package) | yes | 7.3(b) with const_0 in two slots gives 2(‖z‖² − m²) |
| 5.5 | ContinuousRankLatticesAndFiltrations 5.1, 5.2, 6.4, 9.4, 13.3 | yes (open roadmap, at its head) | yes |  |
| 6.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes (open roadmap, at its head) | yes |  |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 3.1, 3.3 | yes (open roadmap, at its head) | yes |  |
| 6.1 | RealisationOfMatrixRankFunctionals 2.1, 3.3, 3.4 | yes (open roadmap, at its head) | yes |  |
| 6.2 | RealisationOfMatrixRankFunctionals 2.3, 9.1, 9.4, 9.5 | yes (open roadmap, at its head) | yes | 9.4: complete strict measured system with rel(v[U∘l], U(o_φ)^ρ) = r_φ(v, l) |
| 6.2 | LatticeSystemsWithRealScalingAndPlaces 3.1–3.3 | yes (open roadmap, at its head) | yes |  |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1, 4.3, 10.1 | yes (open roadmap, at its head) | yes | 10.1 needs chain and tails, which 6.2 provides; (C2), (C3), (C6); 4.3(b) |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes (open roadmap, at its head) | yes |  |
| 6.3 | RealisationOfMatrixRankFunctionals 9.5 | yes (open roadmap, at its head) | yes |  |
| 6.4 | EntropyProfilesAndGaussianModels 4.2, 5.3, 5.5, 8.1–8.6 | yes (accepted board package) | yes |  |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces 4.1, 4.3 | yes (open roadmap, at its head) | yes | 4.3(c): ind(trunc_φ A) → ind(A) |
| 6.4 | RealisationOfMatrixRankFunctionals 9.1 | yes (open roadmap, at its head) | yes |  |
| 6.5 | EntropyProfilesAndGaussianModels 8.1, 8.4 | yes (accepted board package) | yes |  |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 3.2, 3.3, 4.1–4.3 | yes (open roadmap, at its head) | yes |  |
| 6.5 | RealisationOfMatrixRankFunctionals 3.4 | yes (open roadmap, at its head) | yes |  |
| 6.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes (open roadmap, at its head) | yes |  |
| 7.1 | EntropyProfilesAndGaussianModels 8.5, 9.1 | yes (accepted board package) | yes |  |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.4, 12.5 | yes (open roadmap, at its head) | yes | 12.5: the closure of a generated family is a finite-mass system |
| 7.2 | EntropyProfilesAndGaussianModels 4.2, 8.3–8.5, 9.1, 10.1 | yes (accepted board package) | yes |  |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 4.2, 5.1, 5.3, 9.1–9.3 | yes (open roadmap, at its head) | yes | 9.3(b): mass-one system over ℚ under the trivial scalar condition |
| 7.2 | ContinuousRankLatticesAndFiltrations 10.1, 12.5 | yes (open roadmap, at its head) | yes |  |
| 8.1 | EntropyProfilesAndGaussianModels 5.3, 5.5, 8.4, 9.3, 9.4 | yes (accepted board package) | yes |  |
| 8.1 | ContinuousRankLatticesAndFiltrations 5.1 | yes (open roadmap, at its head) | yes |  |
| 8.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes (open roadmap, at its head) | yes |  |
| 8.2 | EntropyProfilesAndGaussianModels 8.7 | yes (accepted board package) | yes |  |
| 8.3 | EntropyProfilesAndGaussianModels 9.7 | yes (accepted board package) | yes | 9.7 asks no atoms and convergence on unit-column systems with labels in A or const_0 |
| 8.3 | RealisationOfMatrixRankFunctionals 1.3, 3.2 | yes (open roadmap, at its head) | yes | 3.2 asks every matrix over R, labels in Λ ∪ {∗} |
| 8.4 | EntropyProfilesAndGaussianModels 9.7 | yes (accepted board package) | yes |  |
| 8.5 | RealisationOfMatrixRankFunctionals 2.1, 3.1, 3.3 | yes (open roadmap, at its head) | yes |  |
| 8.5 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 12.1, 12.5 | yes (open roadmap, at its head) | yes |  |
| 8.5 | EntropyProfilesAndGaussianModels 8.3 | yes (accepted board package) | yes |  |
| 9.1 | EntropyProfilesAndGaussianModels 8.4, 8.5 | yes (accepted board package) | yes |  |
| 9.2 | EntropyProfilesAndGaussianModels 4.4, 4.5, 5.3, 8.4–8.6, 9.5 | yes (accepted board package) | yes | 9.5 decrease clause needs m(z) = 0; 4.4 gives nonnegativity for large ϱ |
| 9.3 | EntropyProfilesAndGaussianModels 4.5, 5.3, 5.5, 7.3, 10.3 | yes (accepted board package) | yes |  |
| 9.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes (open roadmap, at its head) | yes |  |
| 9.4 | EntropyProfilesAndGaussianModels 7.1, 7.4, 10.3 | yes (accepted board package) | yes | 7.4 is one of the base's own outlined routes |
| 9.4 | ContinuousRankLatticesAndFiltrations 12.4, 13.3 | yes (open roadmap, at its head) | yes |  |
| 9.5 | EntropyProfilesAndGaussianModels 8.5 | yes (accepted board package) | yes |  |
| 10.1 | EntropyProfilesAndGaussianModels 4.7, 7.1, 7.3 | yes (accepted board package) | yes | 7.3(a) is one of the base's own outlined routes |
| 10.1 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes (open roadmap, at its head) | yes |  |
| 10.2 | EntropyProfilesAndGaussianModels 4.7, 5.5, 8.4–8.6 | yes (accepted board package) | yes |  |
| 10.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes (open roadmap, at its head) | yes |  |
| 10.3 | EntropyProfilesAndGaussianModels 4.7, 10.2, 10.4 | yes (accepted board package) | yes | 10.4 with n = 2; 10.2 for the moments |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes (open roadmap, at its head) | yes |  |
| 11.1 | EntropyProfilesAndGaussianModels 1.2, 2.1, 2.2, 4.1 | yes (accepted board package) | yes |  |
| 11.2 | EntropyProfilesAndGaussianModels 4.7 | yes (accepted board package) | yes |  |
| 11.3 | EntropyProfilesAndGaussianModels 4.5–4.7, 5.5, 8.3 | yes (accepted board package) | yes |  |
| 11.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes (open roadmap, at its head) | yes |  |
| 11.5 | EntropyProfilesAndGaussianModels 4.6, 5.5, 10.1, 10.2 | yes (accepted board package) | yes | 5.5: ‖pow_c(x)‖ = ‖Σ_j x_j‖ and ‖x‖ = 0 iff x = zero |

**Sources.** The manifest has one source, AAC26, and the author flagged no locator as unverified. For the fifteen sampled sections I read the cited files through the sources service at the manifest's commit (21 files; two of them as repository pages, the raw files being refused), and eight further passages (1.2, 2.1, 5.4, 5.5, 7.1, 8.3–8.5, 11.1). Each file holds the statement the README attributes to it:

- 1.1, 1.3: the weighted law on ℝ × ℝ, its probability and second moments, and p, q, r with p² = ∫ z₁², pq = ∫ z₁z₂, q² + r² = ∫ z₂², with convergence for abs(f) ≤ C(1 + ‖z‖), linear growth as the README says (AAC26, CLM/CastGtNeSec.lean, lines 23–37 and 90–95 of its extraction).
- 4.2: the statement for every alphabet N′ and every filtration on I, and the input lemma with T ≥ 0, agreement after T and e_I ≤ ε at positive times (SRI/SetoidComap.lean line 862; SRI/IoiIicInterIoi.lean line 155).
- 4.3: the Cauchy property, the chain law and independence of the limit, the prime-defect axioms, and the final statement from the binary to the mixed alphabet only (SRI/TendstoGtDist.lean line 56; SRI/IsHomogeneousSubalgebraCondition.lean lines 139, 168; SRI/LimValid.lean line 114; SRI/NonemptyMixedAlphabetSeedOfBinary.lean line 20).
- 5.1–5.5: the structure over a field K with the same eight axioms, the action on filtrations, the opposite pair, the entropy formulas with the three cases of 5.4(b), and the fixed-filtration statement with density in one coordinate (GM/GaussianGeometry.lean lines 27–46, 50–82, 84–104, 127–135, 180).
- 8.1: the five items, and with them 7.1 and 8.3–8.5 (SRI/SubEqApp.lean lines 47–104, 113, 141, 149, 171).
- 9.3: convergence of distances, dist lift, add and lift (SRI/UpTopStart.lean lines 61, 83, 109, 121).
- 10.1–10.3: the law of copy sums, the ultralimit functionals with GF, the pair (p, q, r) for all pairs, prod, add, lift and dist lift (CLM/DoubleModel.lean lines 35, 89, 124–169; CLM/MatrixEqUniv.lean line 72; CLM/LimValid.lean line 70; CLM/PowerInvariantGaussianModel.lean line 33).
- 11.2, 11.3: the divisor sets of (i!)^i, the weights (#D·d)^(−1/2), their vanishing and the bound for primes p ≤ i, for these sets only; the definition of power invariance and the statement (CLM/MemInjInjectiveUnpairData.lean lines 690–832; CLM/ExistsUltrafilterFilter.lean line 128; CLM/MoveMulCarry.lean line 132).
- 11.5: the chain law, (power) for rational matrices and the geometry over ℚ (CLM/MassRep.lean lines 24, 34, 50).

Where the README states more than the source (E in place of ℝ², quadratic growth, every countable alphabet, a commutative ring, CA and pair in place of GF, every Følner sequence), it says so at the section, and I checked the extra generality in the table above. The manifest was left as the author recorded it: the files I fetched are files of the same work under its one key.

Source independence: 23 passages compared with 1 source, none shared (the source is Lean code without prose; no identifier or field name of it is used); largest share AAC26, 98 of 98 locators; contents compared with AAC26's folders: independent (every layer from 3 on draws on two or three of its six folders, and Layers 1–2 and 9–11 interleave them in dependency order).

Research link: none found — the README names no published result that states or uses its targets. Its only source is AAC26, an unrefereed machine-written Lean development. Layer 1 is a corollary of the Lindeberg–Feller theorem (MathematicalStatisticsAsymptotic 1.2, van der Vaart, Prop. 2.27 as cited there).

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. The headline notions (seed model, represented and power-invariant Gaussian model, Gaussian geometry, the representation theorem) are carried only by AAC26, a GitHub repository of machine-written Lean files, unrefereed by the README's own description; no refereed source found in the README or the manifest. The field is mathematics (probability on rank lattices). Only the central limit theorem of Layer 1 has refereed literature behind it.

## Not verifiable

- The three routes the README marks as outlines (the input lemma of 4.2, steps 3 and 5 of 7.2, the independence statement 9.4): I checked their statements against the source's declarations, not the proofs.
- Forty of the 61 cited source files were not opened; they belong to sections outside the sample.
- The licence of AAC26: I read the manifest's note (Apache-2.0) and did not open the repository's licence file.
- Whether a binary seed model exists: no roadmap states one, and the test above only shows that the axioms do not contradict each other on one system.

Automatic checks set aside as false positives: the list of 31 backticked names said to occur nowhere in the pinned libraries; all 31 are this roadmap's own declarations and are declared in `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- **Scope.** All 98 locators point into AAC26, a GitHub repository of machine-written Lean proofs; `packages/EntropyProfilesAndGaussianModelsPartII/README.md` (References) calls it unrefereed. No refereed source states the headline notions.
- **Scope.** Personal mathematics: the source's authors are L. Alpöge and A. V. Sutherland (readable edition); the board's committer is CBirkbeck. No name matches.
- **Scope.** The existence chain (4.3, 9.5, 11.4, 11.5) assumes a binary seed model. No roadmap on main, open pull request or package constructs one; the README assigns it to GaussianModelsFromPlanarPricesPartII, which exists nowhere.
- **Scope.** The supplier EntropyProfilesAndGaussianModels is an accepted board package only, and four further suppliers are open pull requests of the same family resting on the same source.
- **Licence.** AAC26 is recorded as Apache-2.0 at commit 91ea0fd. The axioms of 5.1 are listed in the order of the fields of the source's structure (GM/GaussianGeometry.lean, lines 27–46 of its extraction), under different names and carriers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c15407798e49e0b8f59af3992e43622c44581ced", "job": "REV-PKG-EntropyProfilesAndGaussianModelsPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
