<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37371#issuecomment-7815087486 -->
Review (claude) of a7499bd

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. The field is mathematics (probability on partition filtrations, rank functions of modules). Every headline target and central notion (seed, represented and power-invariant models, Gaussian geometries, the representation theorem) is stated only in AAC26, a machine-written, unrefereed Lean repository on GitHub (2026), verified by reading its files at the recorded commit; no refereed source found in the README. Its authors (Alpöge, Sutherland) do not match the design's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 18 passages compared with 1 source (the definitions of 2.1, 3.1, 5.1, 9.1, 11.3 and 11.4, and the statements of 1.1, 1.3, 5.2, 5.4, 6.2, 6.3, 8.1, 8.2, 9.2, 9.3, 10.2 and 10.3), none shared in wording; largest share AAC26, 42 of 42 source lines; contents compared with AAC26's folders: independent.

**Research link:** none found

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the headline targets are stated only in an unrefereed, machine-written Lean repository (AAC26), not in refereed literature. The design is accepted. The one finding of the second round (the action of the renaming group stated for paths outside Q) and its two small corrections are repaired, the same slip occurs nowhere else in the text, and the fifteen sampled targets agree with the source files their source lines name. There are one small correction and two format notes, none blocking.

Source independence: 18 passages compared with 1 source (the definitions of 2.1, 3.1, 5.1, 9.1, 11.3 and 11.4, and the statements of 1.1, 1.3, 5.2, 5.4, 6.2, 6.3, 8.1, 8.2, 9.2, 9.3, 10.2 and 10.3), none shared in wording; largest share AAC26, 42 of 42 source lines; contents compared with AAC26's folders: independent.

Research link: none found

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. The field is mathematics (probability on partition filtrations, rank functions of modules). Every headline target and central notion (seed, represented and power-invariant models, Gaussian geometries, the representation theorem) is stated only in AAC26, a machine-written, unrefereed Lean repository on GitHub (2026), verified by reading its files at the recorded commit; no refereed source found in the README. Its authors (Alpöge, Sutherland) do not match the design's author.

## C01 — "Downstream consumers" gives 5.1–5.5 for the second part of ArithmeticGaussianGeometries, where the plan and the numbering table give 5.1, 5.2 and 5.5.

This is the pattern of the second round's correction on two other consumers, in the one entry that was not touched. The paragraph on ArithmeticGaussianGeometries (line 1183) says that its Part II is planned to use "Gaussian geometries over F_P and its algebraic closure with their first consequences (5.1–5.5)". The `consumers` entry of `design/plan.json` for that roadmap reads §§10, 10(b), 10(c) → 5.1, 5.2, 5.5, and the numbering table after the Conventions sends §10 to 5.1, §10(b) to 5.2 and §10(c) to 5.5; 5.3 and 5.4 are §10(a), which that entry does not list. So a reader of the README is told that 5.3 and 5.4 are used there, and a reader of the plan that they are not.

Either "(5.1, 5.2, 5.5)" in the README, or §10(a) added to the plan's entry, makes the two agree. No statement depends on it.

## N01 — In Layer 1 the letter S is both the covariance of μ and the index set of the weights.

The opening of Layer 1 (line 106) fixes S as the covariance, and 1.1 (line 110) then writes a family of weights (w_c)_(c ∈ S), following base 4.7; the route of 1.1 has "Σ_c w_c²·S = S" with c ranging over the other S. Another letter for one of the two (Σ for the covariance, say) would remove the clash.

## N02 — The needs line of 5.1 lists fewer sections than its axioms use.

(equivariance), (scale), (lift) and (power) use the transport by 𝒢, D_ξ and L^I_ϱ, the scalar action on L² filtrations and column spans: base 2.2 and 4.2, ContinuousRankLatticesAndFiltrationsPartII 4.1 and RealisationOfMatrixRankFunctionals 1.3. The Conventions name all of them as inherited notation and the supplier contracts list them, so nothing is unowned; the needs line of 5.1 (line 445) could list them as 3.1's does for column spans.

## Repairs of the second round

| Second-round remark | Repaired passage | State |
| --- | --- | --- |
| The Summary's rigidity bullet and the API sentence of 9.1 stated the equivariance for every path (P2) | Summary: "… act on M by rank-preserving morphisms that carry the steps of F x to those of F(g·x) for every path x in Q." 9.1: "… with φ_g((F x)_b) = (F(g·x))_b for finitely supported x, and Layer 8 applies to (M, F)." | repaired; both now agree with 8.5 ("whenever Q(x)") and with the source statement, which carries the hypothesis Q x (AAC26, SRI/SubEqApp.lean) |
| Same pattern, found by the repair: the Check of 8.5 | "For a renaming g on I and x with Q(x) on a set disjoint from I, g·x = x (base 4.4), so φ_g fixes the steps of F x." | repaired; base 4.4 has the clause used |
| The source line of 4.1 said the source states 4.1–4.3 for the mixed alphabet only | "The source states 4.1 and 4.3 for the mixed alphabet with this bin, and 4.2 for every alphabet." | repaired; in AAC26, SRI/SetoidComap.lean, the statement behind 4.2 stands in a section on two arbitrary alphabets and assumes only that x is a filtration on I, and the mixed alphabet enters after it; SRI/ApproxDivLeDivRight.lean defines the approximation on the mixed alphabet only |
| "Downstream consumers" against the numbering table, two roadmaps | "… and its Part II 5.1–5.4."; "… over an algebraic closure of F_p (5.1) with 5.2–5.4, and its Part II 5.1." | repaired; one further entry of the same paragraph remains (C01) |

The pattern of the finding, an identity of F or of the action stated without restricting the paths to Q or to the finitely supported filtrations, was looked for in every section. 5.1–5.5 stand under "for finitely supported filtrations"; 8.1–8.4 carry Q(x) or "paths satisfying Q"; 9.3, 10.1–10.3 and 11.5 carry "finitely supported" or "filtrations on I"; the second sentence of the rigidity bullet says "at paths in Q". No other instance.

## Supplier citations of the changed sections

The base, EntropyProfilesAndGaussianModels, was read as its package on the board (it has passed from design to package since the second round); the four sibling roadmaps at their open heads; the others on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 8.5 Check | EntropyProfilesAndGaussianModels 4.4 | yes | yes | "a renaming on I fixes every filtration on a set disjoint from I" |
| 8.5 (Summary sentence) | EntropyProfilesAndGaussianModels 8.3 | yes | yes | move: f(g·s) = f(s) for g ∈ 𝒢 |
| 8.5 (Summary sentence) | EntropyProfilesAndGaussianModels 8.5 | yes | yes | Q(x) implies Q(g·x); the transported systems are Q-admissible |
| 8.5 | RealisationOfMatrixRankFunctionals 2.1, 3.1, 3.3 | yes | yes | words, the rank formula, Lipschitz bounds |
| 8.5 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 12.1, 12.5 | yes | yes | 12.1: rank-preserving morphisms and actions; 12.5: generated closures |
| 9.1 | EntropyProfilesAndGaussianModels 8.4, 8.5 | yes | yes | GF(Q, J, Δ); the finitely supported filtrations satisfy the closure conditions |
| 4.1 (source line only) | EntropyProfilesAndGaussianModels 1.1, 1.2, 4.1 | yes | yes | the mixed alphabet is ℕ × ℕ with s(a, b) = a + 2; conditions (i)–(vii) |

No other cross-roadmap citation was added or changed. Beyond the changed sections I resolved every cited section again: the 42 of the base, the 13 of ContinuousRankLatticesAndFiltrations, the 6 of its Part II, the 10 of RealisationOfMatrixRankFunctionals, the 13 of LatticeSystemsWithRealScalingAndPlaces, and ProbabilisticAndMetricNumberTheory 5.1a, EntropyAndSourceCoding 1.3 and MathematicalStatisticsAsymptotic 1.2 exist under the numbers cited, and the clauses used were read (listed under "Verified sound").

## Sources: the sampled targets

All read at the commit the manifest records. Each statement is in the file its source line names.

| Target | File(s) opened | What the source has there |
| --- | --- | --- |
| 1.1 | CLM/CastGtNeSec.lean, CLM/MeasureEqProd.lean | the weighted law on ℝ × ℝ as the image of a product measure; it is a probability measure with the second moments of μ; the product formula for one more summand. The design's source line says exactly this and claims the statement on E as its own |
| 1.3 | CLM/CastGtNeSec.lean, CLM/MemLpStrongDual.lean | existence of p, q, r with p² = ∫z₁², pq = ∫z₁z₂, q² + r² = ∫z₂², and convergence of ∫ f for continuous f with abs(f) ≤ C(1 + ‖z‖); linear growth, as the source line says |
| 2.1 | SRI/IoiIicInterIoi.lean | the definition (two square roots, in the order of the design), e ≥ 0 and e(Y, Y) = 0; also the input lemma of 4.2 with its hypotheses T ≥ 0, agreement after T, e ≤ ε at t > 0 |
| 3.1 | SRI/RepresentsColumnFunctional.lean, GM/BinaryGaussianModel.lean | the seed structure with move (integer matrices, nonnegative labels, no unit-column condition), normal, add, prod, Δ and the prime-defect axioms; the representing structure with mass 1, F(zero) = 0 and equality on Q-admissible systems |
| 5.2, 5.4 | GM/GaussianGeometry.lean | the action on filtrations, isometry, compatibility with ⊞, scaling, shifts, first moments and pairings, g·F(x) = F(g·x) under finite support, stability of step-generated subspaces; the bound by the two square roots and the formula under Y ≤ Y′, Y′ ≤ Y or additive entropy |
| 6.2 | TFR/IsomRelIdentity.lean, TFR/SubmoduleSystemSub.lean, TFR/ShiftPreorder.lean, TFR/MonoLevel.lean | a lattice system over ℤ with chain and tails, U monotone, U(o_φ) = shift_(−φ)(o), dense generation by U(x) + O_φ, the shift formula, and log index r_φ(v, l) − card(ρ)·φ |
| 6.3 | SRI/LocalResolutionDataNeZero.lean, TFR/ShiftPreorder.lean, TFR/SubEqApp.lean | the five clauses (monotone, U(o) = o, U(sh_ϑ x) = scale_(−ϑ) U(x), dense generation by truncations, log index of truncated column spans) and the existence statement |
| 8.1 | SRI/SubEqApp.lean | (a)–(e), each under Q(x), Q(x′) |
| 8.2 | SRI/CoordLeWithZero.lean, SRI/SubEqApp.lean | the one-sided relabelling bound for f with the column axioms below J; J(T(x, x′, 0)) ≤ d(F x, F x′) |
| 9.2 | SRI/ChainLiftValidData.lean, SRI/UpTopStart.lean, SRI/ValidValid.lean, SRI/GaussianSeedModelTop.lean, SRI/AtTopGe.lean | the decrease on [ϱ₀, ∞), the bounds, pair on common chains, and GF for the limit with Δ along an ultrafilter finer than ϱ → ∞ |
| 9.3 | SRI/UpTopStart.lean | convergence of distances, dist lift, add, lift |
| 10.2 | CLM/LimValid.lean, CLM/DoubleModel.lean | boundedness of f(T_W s), the ultralimit, pair for all pairs with d(F_P x, F_P x′), GF |
| 10.3 | CLM/DoubleModel.lean, SRI/NonemptyPowerInvariantGaussianModel.lean, CLM/PowerInvariantGaussianModel.lean | ν = γ with d² = (p − q)² + r², equal distances, normal, prod, add, lift, dist lift |
| 11.3 | CLM/ExistsUltrafilterFilter.lean, CLM/PowerInvariantGaussianModel.lean, CLM/MemInjInjectiveUnpairData.lean, CLM/MoveMulCarry.lean | the definition (integer v with the unit-column condition, labels on the blocks); the statement for one sequence of weights, the divisors of (i!)^i, as the source line says |

Also opened for the repairs: SRI/SetoidComap.lean, SRI/ApproxDivLeDivRight.lean, SRI/RepresentedGaussianModel.lean. No locator was flagged by the author as unverified.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, rigidity, last sentence (repaired) | Q = {zero}; the second round's x₀ ∉ Q with F(x₀) = const_1 | g·zero = zero and the steps W, 0 of const_0 are fixed; x₀ is outside the quantifier, so rank 1 against rank 0 is no counterexample | holds | none |
| 9.1 API (repaired) | Q the finitely supported filtrations | it is 8.5 at this Q; the closure conditions hold by base 8.5 | holds | none |
| 8.5 Check (repaired) | g a renaming on I, x on I′ disjoint from I with Q(x) | g·x = x by base 4.4, so φ_g((F x)_b) = (F x)_b | holds, and uses Q(x) | none |
| 1.1 (sampled) | w = (1/√2, 1/√2), μ = (δ_(−1) + δ_1)/2; w = (1) | masses 1/4, 1/2, 1/4 at −√2, 0, √2, variance 1; μ_w = μ | holds | N01 |
| 1.2 (headline) | Lindeberg sum; tails of f⁺; third-moment Check | Σ_c w_c²∫_(‖ξ‖>ε/w_c)‖ξ‖² ≤ ∫_(‖ξ‖>ε/max w)‖ξ‖² since Σ w_c² = 1; {f⁺ ≥ R} ⊆ {g ≥ R/C − 1} and f⁺ ≤ 2Cg there for R ≥ 2C; z³(1 + z)^(−4) ~ 1/z, not integrable | holds; the two Tau Ceti lemmas have the hypotheses the route supplies (continuous g ≥ 0, weak convergence, convergent integrals with finite limit) | none |
| 1.3 (sampled) | S₁₁ = 0; S = [[1, 1], [1, 1]]; S₁₁ > 0 | p = 0, pq = 0 = S₁₂ forced by S₁₂² ≤ 0; p = q = 1, r = 0; q² = S₁₂²/S₁₁ ≤ S₂₂ | holds; γ depends only on p², pq, q² + r² (base 10.1) | none |
| 2.1 (sampled) | Y = π_({0}), Y′ = π_({1}); Y = π_J, Y′ = ⊤; Y = Y′; comparison with the Rokhlin distance ρ | √(log 2) + √(log 2); √(2 log 2) + 0; 0 + 0, and conversely e = 0 forces H(Y ⊓ Y′) = H(Y) with Y ⊓ Y′ ≤ Y, so equality by base 3.2 (support needed, and present); √(a + b) ≤ √a + √b ≤ √(2(a + b)) | holds | none |
| 2.2 Check | the stated maps A, A′ | joint masses 1/2, 1/4, 1/4; H(L, L′) = 1.040, H(L′) = 0.562, H(L) = 0.693; conditionals 0.477 and 0.347; Fano bound h(1/4) + (1/4)·log 1 = 0.562 | true | none |
| 3.1 (sampled) | v = (0) in move; identity system | rank 0 on both sides; icr(1, y, β) = Σ(m(y_j) + β_j) by base 9.3, so diag iff m(F x) = 0 | holds; fields agree with the source structures | none |
| 4.1(c), (d) | s = 3, k = 2, k′ = 3; s = 5, k = 2 | letters 0, 0, 1, 2 and 0, 0, 0, 1, 1, 1, 2, 2: one disagreement of 8, bound 3/4; counts 1, 1, 1, 1, 0 between ⌊4/5⌋ = 0 and ⌈4/5⌉ = 1 | holds | none |
| 4.3 (headline) | first Check: I ⊆ ℕ finite, bin(n, 0) = n on I | ⌊2d_k/2^k⌋ is the leading digit, so approx_k is the identity on I and pull_k x = x; a global bin(n, 0) = n would hit bin(0, 1) | holds, not vacuous | none |
| 5.2 (sampled) | const_c; step of F x | steps W and 0 are fixed by every morphism; φ_g((F x)_a) = (F(g·x))_a with g·x finitely supported (base 4.4) | holds; ContinuousRankLatticesAndFiltrationsPartII 8.2(d) gives the isometries, ∗ and dilations | none |
| 5.4 (sampled) | Y = π_({(0,0)}), Y′ = π_({(0,1)}); Y ≤ Y′ | both coordinates have size 0 + 2 = 2 on the mixed alphabet; d² = 4 log 2 − 2 log 2 = 2 log 2 ≤ e² = 4 log 2; in the comparable case 2H(Y) − H(Y) − H(Y′) = e² | holds | none |
| 5.5 | base 7.3(b) with y′ = const_0, z = const_0, z′ = g·z° | d² = ‖z°‖² + ‖z°‖² + 2·m(z°)·(−m(z°)); total error ε + √2·ε + ε | holds | none |
| 6.2 (sampled) | κ empty; φ ≤ φ′ | lattice O_φ^ρ, log index −card(ρ)·φ = r_φ − card(ρ)·φ by (r1); rel(O_φ^ρ, O_φ′^ρ) = card(ρ)(φ′ − φ) by 9.5 of the supplier | holds | none |
| 6.3 (sampled) | T = ℝ, o = 0, sh_ϑ(x) = x + ϑ, the stated r | v = (1), φ = 0: ∫_(−∞)^0 1[x ≥ −t] dt = max(0, x); (r2): the appended columns have full rank on [φ, φ′], adding card(ρ)(φ′ − φ); (r3) by t ↦ t − ϑ; (r8): max(0, x + φ) → 0 | holds; the Check is a model | none |
| 6.4, (r8) | one column, tag (x, β) | raise by −β gives f(T(x, zero, ϑ)) + β with ϑ = −φ − β, so r_φ = f(T) − ϑ ∈ [0, G(‖x‖, ϑ)] | holds | none |
| 6.5(c) | P = (1 1), P′ = (1 q) | P′ keeps the unit column (1), so unit of base 8.4 applies to it; no closed system has 0·o = scale_t(o), since ind(scale_φ(o)) = −φ are distinct | holds | none |
| 7.2 (headline) | Q = {zero}, J = icr at const_0; x = zero in step 4 | icr((1 1), (const_0, const_0), (0, ϑ)) = max(0, ϑ) = ϑ + G(0, ϑ); ranks 1 for b ≤ 0 and 0 after | holds; LatticeSystemsWithRealScalingAndPlaces 9.2 defines ρ on closed S ⊆ o^ι with rank ρ(S) = lr(S), 9.3(b) gives the system over ℚ | none |
| 8.1 (sampled) | x = x′ = zero; (c), (d) on a common chain; (e) | max(ϑ, 0) on both sides; 2·2∫_0^∞ G(d, ϑ)dϑ = 2E max(dZ, 0)² = d²; ξ²‖x‖² + ξ²‖x‖² − 2ξ²‖x‖² = 0 | holds | none |
| 8.2 (sampled) | s = s′; identity systems | 0 ≤ 0; β = β | holds; base 8.7 has the hypotheses used (CA(Q, f), f ≤ J, all labels in Q) | none |
| 8.3 with its Checks (headline) | F ≡ const_0 without pair; F_i(zero) = const_(−1/i) | step of const_(−1/i) at level 0 is 0, of const_0 is W: rank 0 against 1, with integrated ranks within card(κ)/i | each Check violates exactly the hypothesis it names | none |
| 9.2 (sampled) | monotonicity; x = zero; independence of I | F_m(L_(ϱ+η) x) = η·T ∗ F_m(L_ϱ x) with m(T) = 0, so base 9.5 gives the decrease; T(L zero, L zero, ϑ) has value ϑ + G(0, ϑ) = max(ϑ, 0); L^(I′∖I)_ϱ zero = D_ϱ F(π_(I′∖I)) is nonnegative for ϱ ≥ 0, so context applies | holds | none |
| 9.3 (sampled) | (c) | d(A ∗ B, A ∗ B₀) ≤ ‖x′‖; d(A ∗ B₀, A₀ ∗ B)² = ‖x‖² + ‖x′‖² + 0; ⟨F(x + x′), F x⟩ ≥ (2‖x‖² + ‖x′‖² − ‖x′‖²)/2; sum of pairings ≥ ‖x‖² + ‖x′‖² = ‖F x ∗ F x′‖², the hypothesis of the criterion 4.2(f) | holds | none |
| 10.2 (sampled) | x = x′; the bound of (a) | ϑ + G(0, ϑ) = max(ϑ, 0); Σ β_(c(j)) ≤ f(T_W s) ≤ J_P(s at zero labels) + Σ ‖x_i‖ | holds; 1.2 on ℝ applies to max(z − ϑ, 0), of linear growth | none |
| 10.3 (sampled) | x′ = x; x′ = zero | p = q = ‖x‖, r = 0, d = 0; q = r = 0 and ν the law of (‖x‖Z, 0) | holds | none |
| 11.2 | D_2; D = {1}; a/b; general q | 2D_2 ∆ D_2 = {1, 8}; ratio 2; (a/b)D ∆ D = (1/b)(aD ∆ bD) ⊆ (1/b)((aD ∆ D) ∪ (D ∆ bD)); proportion ≤ Σ_(p ∣ q) v_p(q)/(e_p + 1) | holds; `IsFoelner` has the four fields the route uses | none |
| 11.3 (sampled) | index and weights of matched pieces; unmatched mass | k′q_j + k < dq_j is a bijection onto [0, dq_j); both weights (#D·d·q_j)^(−1/2); #(D ∖ q_jD) = #{d : dq_j ∉ D} ≤ δ·#D | holds | none |
| 11.5 (headline) | zero labels; chain law | ‖pow_c(x)‖ = ‖Σ_j x_j‖ (base 5.5), so the two families vanish together; the p, q, r of (normal) have the profile second moments by 8.1(b), (d) and base 10.2 | holds | none |
| "Downstream consumers" | the three lists for ArithmeticGaussianGeometries Part II | README 5.1–5.5; plan 5.1, 5.2, 5.5; table §10(c) → 5.5, §10(a) → 5.3, 5.4 | disagree | C01 |

## Duplication and ownership

- By object, at the pins: Tau Ceti has the multivariate Lindeberg–Feller theorem, the two uniform-integrability statements, finite-label entropy with its chain rule and the Rokhlin distance; Mathlib has `IsFoelner`. The design cites each and restates none. Tau Ceti's other Følner material (for instance under TauCeti/GroupTheory/PropertyT) is not the multiplicative sequences of 11.2. Nothing of Layers 3–11 is in the pinned libraries.
- A search of the open roadmaps and of main for seed models, Gaussian geometries, power invariance, closed realisations and the entropy distance finds only the four sibling roadmaps, which name them as planned work, and unrelated uses of the words.
- RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces both say the closed-system realisation of shift-preorder functionals is outside them and planned for a second part of the former, which is neither on main, nor an open pull request, nor a package on the board. Layer 6 is the only text that states it and says where it belongs: the right place while that supplier is still a pull request. No object has two owners.
- No open pull request changes this roadmap, drops an id it cites, or defines one in a revision only.

Overlap check: read RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, ChannelCoding, EntropyAndSourceCoding, InformationTheoreticCryptography; nothing shared (Fano's inequality: EntropyAndSourceCoding 1.3, cited; the closed-system realisation: stated here only, planned elsewhere by name).

## Supplier order

Output of the dependency check:

    candidate: EntropyProfilesAndGaussianModelsPartII is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartII (the intake inserts it when its design is accepted)
    depcheck: 39 roadmaps, 132 edges, 0 problem(s)

No UPWARD or CYCLE line. The design states no gap and no "must provide" line; the one statement planned for suppliers is Layer 6 of this roadmap.

## Completeness and headline theorems

- Every target has its hypotheses, a route, a needs line and a source line; every layer has Examples and Dependencies. The three outlined routes (4.2, 7.2, 9.4) are named in the Conventions.
- The organisation is the roadmap's own: the dependency lines force 6 → 7 → 8 → 9 → 10 → 11 and 2, 3 → 4, and Layers 1 and 5 are placed freely. The source has no table of contents; each layer draws on files of two or three of its folders.
- Headline theorems of the Summary: representation (7.2), rigidity (8.3–8.5), the weighted central limit theorem (1.2), the existence chain (4.3, 9.5, 11.4, 11.5). All four now agree with their sections, hypothesis for hypothesis.
- No process words, pull-request numbers, anchors or machine paths in the README.
- A design has no `Suggested.lean`: the padding probe and the Lean form do not apply at this stage, and this lane does not elaborate.

## Verified sound

- Repairs: the finding and the two small corrections of the second round, each against the passage as it stands and against the source (table above); the pattern searched in all eleven layers.
- Sources: 15 sampled targets against 27 files of AAC26, plus 3 files for the repairs (table above).
- Mathematics: the rows of the table above, each recomputed, covering the changed passages, the sampled targets and the four headlines.
- Library at the pins: `TauCeti.tendstoInDistribution_sum_of_lindeberg` (TauCeti/Probability/CentralLimitTheorem/Multivariate.lean; singular S allowed, sequences along `atTop`), `TauCeti.exists_setLIntegral_le_of_tendsto_lintegral`, `TauCeti.tendsto_lintegral_of_forall_exists_setLIntegral_le` (TauCeti/MeasureTheory/Measure/FiniteMeasure/UniformIntegrable.lean), `TauCeti.labelEntropy`, `TauCeti.condLabelEntropy`, `TauCeti.labelEntropy_pair_eq_add`, `TauCeti.labelEntropy_pair_eq_add_iff_indepFun` (TauCeti/InformationTheory/LabelEntropy.lean); Mathlib `ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.gaussianReal`, `IsFoelner`, `Units.posSubgroup`, `Filter.hyperfilter`, `Ultrafilter.of`, `Nat.cofinite_eq_atTop`, `IsCompact.ultrafilter_le_nhds`, `Real.continuous_negMulLog`, `Real.binEntropy_continuous`, `Nat.pair_eq_pair`, `Nat.pairEquiv`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`. All exist.
- Supplier clauses read: base 2.3, 2.4, 3.2, 3.3, 4.1–4.7, 5.3–5.5, 7.1, 7.3, 8.1–8.7, 9.1, 9.3–9.7, 10.1–10.4; ContinuousRankLatticesAndFiltrations 12.1, 12.5, 13.3; its Part II 4.2 (the criterion (f) needs ‖w‖ ≤ ‖x ⊞ y‖ and ‖x ⊞ y‖² ≤ ⟨w, x⟩ + ⟨w, y⟩, both supplied in 3.2 and 9.3), 8.2(d), 9.2; RealisationOfMatrixRankFunctionals 3.2, 9.1, 9.4, 9.5; LatticeSystemsWithRealScalingAndPlaces 4.2, 5.1, 9.1–9.3, 10.1; EntropyAndSourceCoding 1.3 (H(X | Y) ≤ h(Pₑ) + Pₑ·log(|A| − 1), which gives the bound of 2.2 for δ ≤ 1/2); MathematicalStatisticsAsymptotic 1.2; ProbabilisticAndMetricNumberTheory 5.1a.
- Downstream use: the representation theorem 7.2 (Summary; the remark of base 8.4), 9 clauses: Q with the closure conditions → base 8.5; column functional with CA → base 8.3; pair, scale, unit → base 8.4; mass-one system over ℚ → ContinuousRankLatticesAndFiltrations 10.1; represents → 3.1 with base 9.1; generated by its steps up to closure → Conventions, 7.1, ContinuousRankLatticesAndFiltrations 12.5; closed realisation → 6.4; trivial scalar condition → 6.5(c) with LatticeSystemsWithRealScalingAndPlaces 4.2; reduction over ℚ → LatticeSystemsWithRealScalingAndPlaces 9.1–9.3.
- Downstream use: the existence chain ending in a Gaussian geometry over ℚ (Summary; "Downstream consumers"), 5 clauses: binary seed model → 3.1 (a hypothesis, as the scope section says); seed model on a countable alphabet → 4.3; represented model → 9.5; power-invariant model → 11.4; Gaussian geometry over ℚ → 11.5 with 5.1.
- Downstream use: the definition of a Gaussian geometry over R (5.1; "Downstream consumers"), 10 clauses: finite-mass system of mass 1 → ContinuousRankLatticesAndFiltrations 10.1; F on paths → base 4.1; action by rank-preserving morphisms → ContinuousRankLatticesAndFiltrations 12.1; equivariance → base 2.2, 4.2; chain → base 10.1; normal → base 10.2; scale → base 4.2 and ContinuousRankLatticesAndFiltrationsPartII 4.1; add → base 4.2 and ContinuousRankLatticesAndFiltrationsPartII 4.2, 7.2; lift, dist lift → base 4.2; power → base 4.6 and RealisationOfMatrixRankFunctionals 1.3.

## Not verifiable

- The planned consumers (ArithmeticGaussianGeometries and the others of "Downstream consumers") are neither on main, nor open pull requests, nor packages on the board, so the sections they are said to use could not be compared with them (C01 compares the design's own lists).
- The source files of the 27 targets outside this round's sample were not opened again; for them I rely on the second round, which opened 37 files.
- AAC26's NOTICE file, from which the manifest records the licence, was not opened.
- Ownership against board packages other than the base: the list of packages under review that I was given is empty, so only the base was read.
- Elaboration: not available in this lane, and the design has no Lean file.

## Source issues

- none

## For the human reviewers

- Scope: every headline target rests on AAC26 only, a machine-written, unrefereed Lean repository (`sources.toml`, version note); no refereed source states seed models, Gaussian geometries or the representation theorem.
- Licence: AAC26 is recorded as Apache-2.0 from its NOTICE file, which I did not open; the design reuses no code, and five definitions list the clauses of the source's structures.
- Supply: the base EntropyProfilesAndGaussianModels is a package on the board, not on main and not an open roadmap pull request; this design cannot be ported before it.
- Ownership: Layer 6 states what RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces announce for a planned RealisationOfMatrixRankFunctionalsPartII; that roadmap, when designed, would cite Layer 6 here.
- The existence chain starts from a binary seed model; no existing roadmap constructs one (planned: GaussianModelsFromPlanarPricesPartII).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a7499bd723823f029467ce32d461d7f695d85e07", "job": "REV-DESIGN-EntropyProfilesAndGaussianModelsPartII~3", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
