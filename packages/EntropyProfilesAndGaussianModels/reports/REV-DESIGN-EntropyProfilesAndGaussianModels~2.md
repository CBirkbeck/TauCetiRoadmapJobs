<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37274#issuecomment-7809615255 -->
Review (claude) of 429a304

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. The field is mathematics (probability on product spaces, lattices of submodules), but every headline target and central notion (entropy profiles, column functionals, the Gaussian chain law) has as its only source AAC26, a machine-written Lean development in a GitHub repository (read from the repository at commit 91ea0fd; a formalisation repository, not a refereed venue). No refereed source found: the README and the manifest cite no other work.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 22 passages compared with 1 source, none shared; largest share AAC26, 47 of 47 locators; contents compared with AAC26 (its folders and files against the layers): independent.

**Research link:** none found. The README names no published result or line of research that its headline targets belong to, lead to or are used by; its only source is the Lean development AAC26, and its consumers are planned roadmaps of the same family.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source is an unrefereed, machine-written Lean development, and no refereed text states the headline theorems. The design is accepted: both findings of the first round (the domain of the axioms of 8.4 and the chain of the Gram formula 5.6) are repaired, as are its seven small corrections and three format notes, and the fifteen sampled sections agree with the source and with my own computations. There are three small corrections and two format notes, none blocking.

## C01 — The Check of 9.7 and the Scope section say that 9.7 composes with RealisationOfMatrixRankFunctionals 3.2, but that statement asks for every matrix over R while 9.7 delivers integer matrices

A reader working over a ring other than ℚ would take the two statements to chain and find that the hypothesis of the second is not supplied. RealisationOfMatrixRankFunctionals 3.2 assumes rank(v[U^i∘g]) → rank(v[V∘g]) "for every matrix v over R", and its own Check says that only over ℚ does it suffice to test integer matrices, since v[U] = (dv)[U] for nonzero integers d (its 1.3). 9.7 concludes convergence for every integer matrix, and Layer 9 is stated over every commutative ring. So the composition is established for R = ℚ, the instance the consumers use, and not as written. In the Check of 9.7 and in the item "Convergence of ranks" of Scope and ownership, say "over ℚ, where 3.2 there needs only integer matrices (its Check), the two compose".

## C02 — The locators of 9.6, 9.3 and of the equality clause of 9.5 name files that hold only definitions or another statement

A reader who opens the files cited for 9.6 finds no theorem. SRI/GaussianRealSub.lean holds five definitions (the unit-column condition, the integrand, the integral, a Gaussian tail and a step map) and one identity of column spans, and GM/BinaryGaussianModel.lean holds definitions only. The statements of 9.6 are in SRI/IntegralCongrAeOfForallEq.lean: additivity on direct sums, the inequality under p·v·q, the block-triangular inequality, the raise formula and invariance under a nonzero integer multiple of a column (lines 144–183 of the worker's text of that file), each for admissible systems over a field at mass 1. The same file holds the two formulas of 9.3 (lines 67–69 and 90–91), which 9.3 locates in SRI/GaussianRealSub.lean and SRI/CardIdentity.lean. SRI/CardIdentity.lean holds the equality case of the box inequality under independent closed classes (lines 23–25), which 9.5 locates in SRI/AtTopGe.lean alone; that file has the inequality and the decrease in ϱ. Add SRI/IntegralCongrAeOfForallEq.lean to 9.6 and 9.3 and SRI/CardIdentity.lean to 9.5, in the README and in the plan.

## C03 — Two more clauses are the roadmap's own generalisations and their locators do not say so

The first round asked that such clauses be marked at 2.4, 6.2 and 8.6; the same holds at two further places. In 10.4 the source treats the plane only: its statement is for finite measures on ℝ × ℝ and closed quadrants (CLM/MeasureEqProd.lean, lines 55–59 of the worker's text), and the form on ℝⁿ with orthants is the roadmap's. In 7.3(b) the source proves the Pythagorean identity under m(y) = m(y′) (GM/Closed.lean, lines 148–149), and the formula with the cross term 2(m(y) − m(y′))(m(z) − m(z′)) is the roadmap's. Both are correct: the route of 10.4 goes through in every dimension (rows below), and the cross term is the product of the means of s − t and u − w under a product of two probability measures (const_1, const_0, const_2, const_0 give 9 = 1 + 4 + 2·1·2). Say at each locator which clause is the roadmap's.

## N01 — The first Check of 8.3 ("diag excludes the zero functional") takes a label x with Q(x); for a predicate that no path satisfies, the zero functional satisfies CA. Say "for a label x with Q(x)", which the closure conditions of 8.5 provide through Q(zero).

## N02 — The second Check of 4.6 uses 2.4 (it cites 2.4(b)), which the `*Needs:*` line of 4.6 does not list; 2.4 is earlier, so list it or mark it as used by the Check only.

## Questions for the author

- 8.7: the sum X = s′ ⊕ ⊕_i T_i is a direct sum over the finite type κ, while add is stated for two systems. I read the route as using mono with permutation matrices to reindex an iterated binary sum (and 8.6 for κ empty); is that the intended reading?

## Verified sound

**Repairs of the first round, finding by finding.**

- F01 (domain of the axioms of 8.4): repaired. 8.4 now reads "As in 8.3, the system s is Q-admissible in (prime), (le), (star) and in the axioms (unit), (scale) and (convex) below; in (prime) and (unit) so is the modified system", and (star) reads "for every Q-admissible s". This is what the source has: in PP/PartitionPathsAndColumnAxioms.lean the fields prime, le, star, unit, scale and convex carry the admissibility of s (AAC26 lines 180–198), prime and unit that of the modified system (lines 180, 194), and pair none (line 199). The new Check (v = (0) has no row allocation and is not admissible) is true.
- F02 (chain of 5.6): repaired. 5.6 now takes "any strict chain of partitions supported on I that contains every restricted level x^I_t and x′^I_t" with ξ_i = sup {t : x^I_t ≤ Y_i}, and the Summary says "whose restricted levels all lie on one strict chain". The source's data require each level to be a member of the chain (PP/AntitoneCastSucc.lean, line 124 of the worker's text) and its existence statement supplies such a chain (lines 222–223). The coarse-chain Check is true (row below).
- C01–C07: repaired. 3.2, the Conventions, Scope and the contracts cite EntropyAndSourceCoding 1.4 as a section added at the end of its Layer 1; the Summary's chain law carries the closure conditions and "on such pairs"; the Wasserstein form is a Check of 5.3 and the contract line points to it; the control of 2.3 uses the indicator of {ω : ω|_I = a}; 9.2 cites SRI/AtTopGe.lean for the lax inequality (its second theorem, line 30); 2.4, 6.2 and 8.6 mark the roadmap's own clauses; the planned roadmaps are described as planned.
- N01–N03: repaired. The table is headed by what its left column is; the four forward references are marked as used by the Check only; ContinuousRankLatticesAndFiltrationsPartII 7.2 is gone from 7.3, and the Sheppard Check assumes nonzero norms.

The repaired patterns in the rest of the text: every other quantification over systems names its domain (8.3 in its opening sentence, 8.6, 8.7, 9.6); the chain of 7.4 has its members in 𝒲(1) by hypothesis; C02 and C03 above are the two places where the pattern of the first round's C05 and C06 recurs.

**Dependency check.** Output on the design README:

    candidate: EntropyProfilesAndGaussianModels is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartII (the intake inserts it when its design is accepted)
    depcheck: 42 roadmaps, 153 edges, 0 problem(s)

No UPWARD or CYCLE line.

**Principles.** No route-specific shortcut, nothing re-planned, no algorithm, no copied passage, no machine path, pull-request number or HTML anchor. A design has no Lean file, so sorry'd data, `set_option`, padding and statability do not arise. The README holds no gap token; the two statements the plan records for suppliers are placed as the rules ask: the equality case of entropy under relabelling as a new unit 1.4 at the end of Layer 1 of EntropyAndSourceCoding (on main that layer ends with 1.3, its README mentions no 1.4, and its open revision keeps 1.1–1.3), and the associativity of convolution here as Layer 6, because ContinuousRankLatticesAndFiltrations is still an open pull request.

**Supplier citations** (ContinuousRankLatticesAndFiltrations, its Part II and RealisationOfMatrixRankFunctionals read at the heads of their open pull requests; the others on main; "base" = ContinuousRankLatticesAndFiltrations).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | ProbabilisticAndMetricNumberTheory §5.1a | yes | yes | finite-label entropy, alphabet bound, additivity |
| 3.2 | EntropyAndSourceCoding 1.4 | planned addition; 1.4 is free on main and at the open revision | yes, by the planned unit | 1.1 there has relabelling by injective maps and nonnegativity of conditional entropy, on which the unit rests; no roadmap, Mathlib or Tau Ceti states the equality case (`labelEntropy_comp_of_injective` has no converse) |
| 6.1 | base 1.3, 7.1, 7.2, 8.1 | yes | yes | 1.3(d) complete lattice; 7.1 formula of ∗; 7.2(b) m(x ∗ y) = m(x) + m(y) |
| 6.2 | base 1.3, 3.3; Part II 4.2, 7.2 | yes | yes | 1.3(d) b ⊓ ⨆ a_i = ⨆ (b ⊓ a_i) for directed families; 4.2(d) (a·x) ⊞ (b·x) = (a + b)·x; 7.2(b) ⊞ = ∗ |
| 7.3 | base 1.3 | yes | yes | directed distributivity |
| 7.3 | base 4.1–4.3 | yes | yes | uniqueness from quadrant values; ν_(x,y); total mass val(⊤), marginals |
| 7.3 | base 5.1 | yes | yes | (b) d² = ∫ (s − t)² dν |
| 7.3 | base 6.4 | yes | yes | (a) approximants with values ⊤, ⊥ or values of x |
| 7.3 | base 7.1, 7.2 | yes | yes | formula of ∗; x ∗ const_c = shift_c(x) |
| 9.1 | RealisationOfMatrixRankFunctionals 1.3; base 3.1, 10.2, 10.3 | yes | yes | v[U] = Σ_i v_i·U_i, distinguished; Sub(ι) a continuous rank lattice of total rank card(ι)·mass |
| 9.2 | base 1.2, 1.3, 3.1, 3.4, 4.3, 10.2, 10.3, 12.4; RealisationOfMatrixRankFunctionals 1.3 | yes | yes | 12.4(a): rank(φA) = rank(A), t(φA) ⊆ φ(tA) |
| 9.6 | base 10.2 | yes | yes | rank–nullity rank(A) = rank(tA) + rank(A ∩ ker t) |
| 9.7 | base 1.2 | yes | yes | (c) joint Lipschitz inequality; rd(a, b) = val(b) − val(a) for a ≤ b |
| 9.7 | base 4.2 | yes | yes | μ_x([a, ∞)) = val(x_a) |
| 9.7 | base 10.2 | yes | yes | A ↦ tA does not increase rank distance |
| 9.7 (Check) | RealisationOfMatrixRankFunctionals 3.2 | yes | partly | its hypothesis is over all matrices over R (C01) |
| 10.3 | base 4.3, 5.1, 10.2; Part II 4.1, 7.2 | yes | yes | 4.1(b) ⟨a·x, b·y⟩ = ab⟨x, y⟩; 7.2(b) ⟨x, y⟩ = M(x, y) |
| 10.3 (Check) | GaussianTailsAndOrthantProbabilities 2.4 | yes | yes | Sheppard's quadrant formula |
| 10.4 | base 4.1 | yes | yes | uniqueness of a finite measure with given quadrant values (n = 2) |

**Library declarations opened at the pins.** Tau Ceti: `TauCeti/InformationTheory/LabelEntropy.lean` (`labelEntropy`, `condLabelEntropy`, `labelEntropy_nonneg`, `labelEntropy_comp_of_injective`, `labelEntropy_pair_eq_add`, `labelEntropy_nonneg_le_log_card` under `IsProbabilityMeasure`, `labelEntropy_pair_of_indepFun`, `condLabelEntropy_nonneg`); `TauCeti/Probability/Quantile.lean` (`MeasureTheory.Measure.quantile` = sInf {x : t ≤ cdf μ x}, `upperQuantile` = sInf {x : t < cdf μ x}, `map_quantile_volume_Ioo` for a probability measure); `TauCeti/MeasureTheory/OptimalTransport/Wasserstein/Quantile/Isometry.lean` (`TauCeti.WassersteinSpace.isometry_quantileLp`, into Lᵖ of (0, 1), with the lower quantile). Mathlib: `MeasureTheory.ext_of_generate_finite`, `MeasureTheory.Measure.countable_meas_level_set_pos`, `MeasureTheory.tendsto_measure_of_null_frontier`, `MeasureTheory.ProbabilityMeasure.le_liminf_measure_open_of_tendsto`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`, `ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.uniformOn`, `Nat.pairEquiv`, `Real.negMulLog`, each in the file the contracts name. The other names were opened in the first round and no pin has moved.

**Sources: the sample.** The author flagged no locator as unverified. AAC26 is a tree of Lean files; I read the cited files at the pinned commit. Line numbers are those of the worker's text of the named file.

| target | file read | what the source has | agrees? |
| --- | --- | --- | --- |
| 2.1 | PP/PartitionPathsAndColumnAxioms.lean 45–50; PP/RenamingGroup.lean 66–71 | renamings on I, the group, transport as the comap along g⁻¹; identity, product, meets, joins, order | yes |
| 3.2 | PP/BlockCopies.lean 28–35 | nonnegativity, H(⊤) = 0, antitone; Y supported on I, Y ≤ Y′, H(Y) ≤ H(Y′) give Y = Y′ | yes |
| 3.3 | PP/BlockCopies.lean 37–40; PP/RenamingGroup.lean 80–81, 99–101 | change of support, additivity on disjoint sets, invariance under a renaming on I | yes; the second clause of (c) and (d) follow as the route says |
| 4.4 | PP/BlockCopies.lean 53–81, 158–159 | each preservation statement; lifts for ϱ ≥ 0 | yes; every real ϱ is the roadmap's, and holds |
| 5.1 | PP/PartitionPathsAndColumnAxioms.lean 93–100 | quantile as a supremum, pairing and distance as integrals over (0, H(I)] | yes |
| 5.2 | PP/PartitionPathNorm.lean (pairing laws 45–82) | uses of the quantile; the tail formula is derived here | yes, by computation (rows below) |
| 5.4 | PP/PartitionPathNorm.lean 59, 88–93 | equality of the pairings under common chains over I and I′; the norm with value 0 off finitely supported filtrations | yes |
| 7.3 | GM/Closed.lean 143–149; SRI/StepsClosed.lean 55–56 | the image-measure identity at mass 1; Pythagoras under m(y) = m(y′); associativity | yes; cross term is the roadmap's (C03) |
| 8.1 | PP/PartitionPathsAndColumnAxioms.lean 104–140 | systems, admissibility, block, direct sum, identity, relabelling, shifts, dilation, column scaling, two-column test | yes |
| 8.4 | same file 177–200 | both packages with the admissibility hypotheses now stated | yes |
| 8.5 | PP/BlockCopies.lean 211–223 | the closure conditions; both predicates satisfy them | yes |
| 8.7 | SRI/CoordLeWithZero.lean 170–176 | f(s) − f(s′) ≤ Σ_i J(T(x_i, x′_i, 0)) for admissible s and Q(x′_i), from CA of f and f ≤ J | yes |
| 9.1 | GM/BinaryGaussianModel.lean 26–36; SRI/GaussianRealSub.lean 22–26 | column span, integrand and integral | yes |
| 9.6 | SRI/IntegralCongrAeOfForallEq.lean 144–183 | add, mono, triangular, raise, unit, over a field | yes; cited files differ (C02) |
| 10.4 | CLM/MeasureEqProd.lean 55–59 | the statement on ℝ², any nontrivial filter | yes; ℝⁿ is the roadmap's (C03) |

**Adversarial pass** (values computed on each side; ✓ = holds).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.1 | size 3, cycle 0→1→2→0, classes {0, 1}, {2}; g·(h·Y) | images {1, 2}, {0}; comap along g gives {0, 2}, {1}; comap of (gh)⁻¹ = h⁻¹g⁻¹ on both sides | ✓ | none |
| 2.3 Check (changed) | I = {0} binary, f ≡ 0, f′ = [ω_0 = a] | counts (2, 0) against (1, 1); f′ ∘ g attains 1 since g is onto | ✓ | none |
| 3.2 | I = {0, 1}: π_I < π_({0}); I = {0}: ⊥ < π_({0}) | 2 log 2 > log 2; log 2 = log 2 with ⊥ unsupported | ✓ | none |
| 3.3 | (b) π_({0}), π_({1}); (c) swap on {0, 1}, Y = π_({0}); controls | 2 log 2 = log 2 + log 2; H_({0,1})(π_({1})) = log 2 = H_({0})(π_({0})); log 2 ≠ 2 log 2; 0 ≠ log 2 | ✓ | none |
| 4.4 | L_(−1) zero and L_(−1) F(π_I) on I = {0}; sum across 0 | levels ⊥, π^I, ⊤ = N_I(⊤); ⊥, ⊤ = zero; x_j(s) ≤ π^(A_j) ≤ π_(A_k) ≤ x_k(t) | ✓ for every real ϱ | none |
| 4.7(a) | general injection ι, t > 0 and t ≤ 0 | both sides relate ω, ω′ through the trace of x_t at (ω ∘ ι)|_I, with agreement off ι(I) for t ≤ 0 (ι injective) | ✓ | none |
| 5.1 | F(π_I), I = {0}; h = H(I); I = ∅ | q = 1, μ = (log 2)·δ_1; the set {t : h_x(t) ≥ h} is closed above by left-constancy; empty domain | ✓ | none |
| 5.2 | tails; N_I(⊤); upper quantile | Leb{h : q ≥ t} = h_x(t); q = −1; sup {t : μ[t, ∞) ≥ h} = inf {x : μ(x, ∞) < h} at level 1 − h/H(I) | ✓ | none |
| 5.3 Wasserstein (new) | I = {0}: F(π_I), N_I(⊤) | δ_1, δ_(−1): W₂ = 2; (log 2)^(1/2)·2 = (4 log 2)^(1/2) | ✓ | none |
| 5.4 | J = {0} ⊂ I = {0, 1}, F(π_J), N_J(⊤); the route with D = H(I ∖ J) > 0 | −log 2 over J; over I the levels π_({0}), π_({1}) are incomparable, q = (1, 0), q′ = (0, −1), pairing 0; with a common chain over I, π_J ≤ x_t ≤ π_(I∖J) is impossible, so x′^J_0 ≤ x_t and no cross term | ✓ | none |
| 5.6 (headline, changed) | chains π_I < π_({0}) < ⊤ and π_I < ⊤ on I = {0, 1} | ξ = (0, 1), ξ′ = (−1, −1), e = (log 2, log 2): log 2 and −log 2 = −∫ q_x; coarse chain gives 0 ≠ log 2 and is excluded | ✓ | none |
| 6.1, 6.2 (headline) | index bookkeeping; z = const_c; a = 0 | (e − δ − a) + (c′ − e) = c′ − δ − a; both sides shift_((a+b)c)(y); 0·z = const_0 with values ⊤, ⊥ | ✓ | none |
| 7.1(c) | S = T = W | mass = mass² | ✓ | none |
| 7.3 | const_1, const_0, const_2, const_0; z = z′ = const_c | 9 = 1 + 4 + 4; d unchanged, cross term 0; (c) by 7.2 on finite joins, then directed joins | ✓ | C03 |
| 8.1 | T(x, x′, ϑ); no rows | both columns are e_1; condition vacuous | ✓ | none |
| 8.2 | v = (1 1), w = (1/2, 1/2); v = (2) | 2·negMulLog(1/2) = log 2 = log(1 + 1); log 2 | ✓ | none |
| 8.4 (changed) | v = (0); d = 0; G(1, 0) | no allocation and not admissible; ϑ + max(−ϑ, 0) = max(ϑ, 0); 1/√(2π) | ✓ | none |
| 8.5 | "nonnegative" under sums and 𝒢; swap on "filtration on {0}" | ⊥ ⊔ ⊥ = ⊥, g·⊥ = ⊥; F(π_({0})) ↦ F(π_({1})) | ✓ | none |
| 8.6 | ρ = ∅ | q of shape κ × ∅ and ∅ × κ: 0 ≤ f(s) ≤ 0 | ✓ | none |
| 8.7 | the three blocks; f = J = icr_F with F ≡ const_0 on Id(x, β) | p·C = C′ ((e_i; −v_i) ↦ (e_i; 0)); [−v E]·[−1; 0] = v; C′ = X·q column by column with equal labels and shifts; Σβ + f(s) ≤ f(s′) + Σ f(T_i) + Σβ; instance 0 ≤ 0 | ✓ | question |
| 9.1, 9.2 | v = (1), y = const_c; ρ = ∅; v = (0) | ∫ (1_(b ≤ c+β) − 1_(b<0)) db = c + β; 0; integrand −1 on (−∞, 0) | ✓ | none |
| 9.4 | ξ = 0; const_0 against const_1 with v = (1) | 0 = 0·icr; abs(β − (1 + β)) = 1 = d | ✓ | none |
| 9.5 (headline) | z = const_c | both sides icr + card(ρ)·c; m(z^ρ ∗ D) = m(z^ρ) + m(D) by the marginals, at total rank card(ρ) | ✓ | C02 |
| 9.6 | F ≡ const_1; triangular; ℤ/2 over ℤ | icr(Id) = Σ (1 + β_j) ≠ Σ β_j, as "diag iff m = 0" says; rank D = rank(image) + rank(kernel part) ≥ rank D_(s′) + rank D_s; icr((1 1)) = 1, icr((1 2)) = 0 | ✓ | C02 |
| 9.7 | hypotheses against the source; composition with 3.2 | filter, mass 1, no atoms, labels by A or const_0 agree; integer matrices against all matrices over R | ✓ statement; Check over ℚ only | C01 |
| 10.1 | p = 0 | Cauchy–Schwarz gives pairing 0, q free, r = ‖x′‖ | ✓ | none |
| 10.3 (headline) | dilation; ρ = ±1 | 2ξ²‖x‖² − 2ξ·ξ‖x‖² = 0; 1/2 and 0 | ✓ | none |
| 10.4 | γ = 0; μ_i = δ_(1/i, 0); μ_i = δ_(−1/i, 0); total masses | ν vanishes on orthants, hence ν = 0; limits are those of δ_0; orthant mass 0 against 1, where no finite ν has these limits; ν(ℝⁿ) = lim ν(Q(−m)) = γ(ℝⁿ) | ✓ in every dimension | C03 |

**Headline theorems.** Gram formula (5.6), associativity along a chain (6.2), box inequality (9.5), Gaussian chain law (10.3); each is stated in the Summary with the hypotheses of its layer.

Downstream use: consequences of the chain law (10.3; from the Summary and the planned consumers), 7 clauses: predicate Q with closure conditions → 8.5; F into L² filtrations of a mass-one system → base 3.1, 10.1, 10.3; the chain law → 10.1; common chain over I → 4.1; pairings and d_I → 5.3, 5.4; cone pairing and norm → Part II 4.1, 7.2; icr_F(T(x, x′, ϑ)) and G → 9.1, 9.3, 8.1, 8.4.

Downstream use: box inequality (9.5), 6 clauses: integer v with the unit-column condition → Conventions, 8.1; L² filtrations of a mass-one system → base 10.3; z ∗ y_i → base 7.1; icr → 9.1, 9.2; m(z) → base 4.3; independent closed classes → 7.1.

Downstream use: Gram formula (5.6), 5 clauses: filtrations on I → 4.1; common chain → 4.1; a strict chain containing every restricted level → 5.6 (existence from 4.1); ξ_i → 5.6; H_I and its strict decrease → 3.1, 3.2.

**Duplication audit.** Searched the open roadmaps and main, by object, for coordinate alphabets, partition paths, the renaming group, entropy profiles, column systems, integrated column ranks and the relabelling inequality of entropy with its equality case: none is stated elsewhere. Finite-label entropy, quantiles, Sheppard's formula, column spans and independent families are cited, not restated. No id this README cites is dropped by an open pull request, and no open pull request changes this roadmap.

Overlap check: read ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, RealisationOfMatrixRankFunctionals (open), EntropyAndSourceCoding (main and its open revision), ChannelCoding, InformationTheoreticCryptography (main); shared objects: laws of convolution (owner ContinuousRankLatticesAndFiltrations 7.2; Layer 6 here says so), independent families (owner ContinuousRankLatticesAndFiltrations 13.3; closed classes are this roadmap's), column spans (owner RealisationOfMatrixRankFunctionals 1.3), entropy under relabelling (owner EntropyAndSourceCoding, by the planned unit 1.4), finite-label entropy (owner ProbabilisticAndMetricNumberTheory §5.1a). ContinuousRankLatticesAndFiltrations and its Part II name partition paths and Gaussian models as outside themselves.

**Completeness.** Every layer has its Dependencies, every target its hypotheses, a `*Needs:*` line and a locator. The organisation is the roadmap's own: the source's folders spread over the layers (PP over Layers 1–5 and 8, SRI over 6, 8, 9 and 10, GM over 7, 9 and 10, CLM over 10), and the order of the layers is forced by their dependency lines except for Layer 6, which depends on nothing here.

**Copyright.** The source is Lean code without prose. I set 22 statements beside its declarations (the 15 sampled, and the definitions of 1.2, 4.1, 7.1 and 10.1, the axioms of 8.3, and the statements of 5.6 and 9.7): the same mathematics in the roadmap's own sentences. Nothing is taken over as a table or a list.

Source independence: 22 passages compared with 1 source, none shared; largest share AAC26, 47 of 47 locators; contents compared with AAC26 (its folders and files against the layers): independent.

Research link: none found. The README names no published result or line of research that its headline targets belong to, lead to or are used by; its only source is the Lean development AAC26, and its consumers are planned roadmaps of the same family.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. The field is mathematics (probability on product spaces, lattices of submodules), but every headline target and central notion (entropy profiles, column functionals, the Gaussian chain law) has as its only source AAC26, a machine-written Lean development in a GitHub repository (read from the repository at commit 91ea0fd; a formalisation repository, not a refereed venue). No refereed source found: the README and the manifest cite no other work.

## Not verifiable

- Elaboration: not available (a design has no Lean file, and this lane does not elaborate).
- The outlined routes of 7.3(a), 7.4 and 9.7 were checked only on the instances above and against the hypotheses of the source's statements; the source file of 7.4 (GM/HSInf.lean) was fetched and not read in detail, 7.4 not being in the sample.
- The repository's licence file was not opened; the manifest records Apache-2.0.
- Ownership against open pull requests was checked through the search of the open roadmaps at their heads; planned roadmaps that exist only as targets cannot be read.

## Source issues

- none

## For the human reviewers

- **Scope.** The only source is AAC26, a machine-written, unrefereed Lean development (`packages/EntropyProfilesAndGaussianModels/sources.toml`); no refereed source states the headline theorems, and the README names no published result they serve.
- **Licence.** AAC26 is recorded as Apache-2.0, read from an author's repository. The axiom labels of 8.3–8.4 (add, diag, mono, triangular, move, context, raise, prime, le, star, unit, scale, convex, pair) coincide with field names in its PP/PartitionPathsAndColumnAxioms.lean.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "429a30478aff98e45e12beed387d921ed215d308", "job": "REV-DESIGN-EntropyProfilesAndGaussianModels~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
