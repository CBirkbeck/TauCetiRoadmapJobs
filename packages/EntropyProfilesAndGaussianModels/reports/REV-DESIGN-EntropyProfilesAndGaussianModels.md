<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37274#issuecomment-7806449871 -->
Review (claude) of 17f357d

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source, none shared; largest share AAC26, 47 of 47 locators; contents compared with AAC26 (its folders against the layers): independent.

**Research link:** none found. The README names no published result or line of research that its headline targets belong to, lead to or are used by; its only source is the machine-written Lean development AAC26, and its consumers are planned roadmaps of the same family.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The axioms (le), (star), (scale) and (convex) of 8.4 do not restrict s to Q-admissible systems, and (star) read "for every s" is satisfied by no pair (J, Δ)

   An implementer who writes PD(Q, J, Δ) from 8.4 as it stands quantifies (star) over all column systems (line 886 says "for every s"), and the resulting package is empty, so every statement that assumes PD or GF, here and in the consumers that 8.4 is written for, is vacuous. The witness: take s with one row, one column and v = (0), any label and shift. A row allocation w of (s.v, sh) must vanish where v does, so w = (0), and its row sum must be 1. None exists, whatever J, Δ, P and ε are; the API of 8.2 says the same ("exists only if no row of v vanishes"). So (star) fails at this s for every J and Δ. The sentence of 8.3 that restricts s and s′ to Q-admissible systems (line 860) is written for CA, and 8.4 does not repeat it: (prime) and (unit) restrict only the modified system, and (le), (scale) and (convex) (lines 885, 891, 892) name no domain. The source restricts all of them: in AAC26, PP/PartitionPathsAndColumnAxioms.lean, the fields `le`, `star`, `scale` and `convex` each carry the hypothesis that s is admissible (lines 181–185 and 195–198 of the worker's text of that file), and `prime` and `unit` require it of s and of the modified system. The roadmap's own 9.6 proves these properties of the integrated column rank "on Q-admissible systems" only, and the Conventions say that no statement depends on the junk values outside them.

   The smallest change: one sentence at the head of 8.4, as in 8.3: in (prime), (le), (star), (unit), (scale) and (convex) the system s is Q-admissible; and "for every Q-admissible s" in (star). Tested on the witness: v = (0) has no unit column, so it is not Q-admissible and (star) asks nothing of it; a Q-admissible v has every e_j as a column, so no row vanishes and row allocations exist (for instance the one supported on the columns c(j)).

2. **F02** (P2) The Gram formula of 5.6 is stated for a strict chain that need not contain the restricted levels of x and x′, and it is false for such a chain

   5.6 (line 632) asks only for a strict chain π_I = Y_0 < ⋯ < Y_r = ⊤ of partitions supported on I and reals with "x^I_t ≤ Y_i iff t ≤ ξ_i", and then asserts ⟨x, x′⟩_I = Σ ξ_i ξ′_i e_i. Every filtration on I has such reals for every such chain (the set {t : x^I_t ≤ Y_i} is a closed lower half-line for i < r), so the hypothesis does not tie the chain to x and x′. Instance: binary alphabet, I = {0, 1}, x = x′ = F(π_({0})), and the chain π_I < ⊤ (r = 1). Then x^I_t ≤ π_I iff t ≤ 0, so ξ_0 = ξ′_0 = 0 and the right side is 0·0·2 log 2 = 0, while ⟨x, x⟩_I = log 2 (5.3(e), and the Check of 5.6 itself with the chain π_I < π_({0}) < ⊤). Read as "there exist a chain and reals for which the formula holds", the statement is true but gives a consumer who has a chain in hand nothing to compute with; the Summary states the intended form ("whose restricted levels form one chain"). The source has the hypothesis: in AAC26, PP/AntitoneCastSucc.lean, the data relating x to the chain require that every level x_t, t > 0, equals some member of the chain (line 124 of the worker's text of that file), and the existence statement at line 222 produces a chain with that property. The route of 5.6 uses it too ("within the chain, h_x(t) ≥ h exactly when x^I_t ≤ Y_i" needs x^I_t to be in the chain).

   The smallest change: "for every strict chain π_I = Y_0 < ⋯ < Y_r = ⊤ of partitions supported on I that contains every restricted level x^I_t and x′^I_t (such a chain exists because x, x′ are on a common chain), and ξ_i = sup {t : x^I_t ≤ Y_i}, …". Tested on the instance: the chain π_I < ⊤ does not contain π_({0}) and is excluded; with π_I < π_({0}) < ⊤ one gets ξ = (0, 1), e = (log 2, log 2) and 0 + 1·1·log 2 = log 2. A negative-control Check with the coarse chain would be worth adding.

**Summary.** The design needs changes, on two points that are each repaired by one clause. The prime-defect and Gaussian functional axioms of 8.4 do not say that the systems they range over are Q-admissible, and the axiom (star), read as written "for every s", has no model. The Gram formula of 5.6 drops the source's hypothesis that every restricted level of x and x′ is a member of the chain, and fails on a coarser chain. Everything else I recomputed holds: the mathematics of Layers 1–10, all supplier citations and all library names resolve. There are seven small corrections and three format notes, none blocking.

## C01 — The equality case of entropy under relabelling cannot be added inside EntropyAndSourceCoding 1.1; it becomes a new unit at the end of that roadmap's Layer 1, and 3.2 should cite that unit

3.2 (lines 295 and 298), the Conventions (line 46), the Scope section and the supplier contracts say that EntropyAndSourceCoding 1.1 "states" the equality case, "next to its relabelling lemma". On main, 1.1 of that roadmap states only relabelling by maps injective on the values of X and nonnegativity of conditional entropy (its README, API of 1.1); the equality case H(g ∘ X) = H(X) iff g is injective on the values of positive probability is in neither that roadmap, ProbabilisticAndMetricNumberTheory §5.1a, nor `TauCeti/InformationTheory/LabelEntropy.lean` at the pin (it has `labelEntropy_comp_of_injective` and no converse). The plan is right to add it there, but an addition is appended after the layer's last unit, here after 1.3, as a new unit with the next free id (1.4 as main stands), and never inserted into an existing unit. So the citation to write is "EntropyAndSourceCoding 1.4" (or the id the addition receives), and the plan's record for this statement should name the layer, not "1.1 … next to the relabelling lemma". An open revision of EntropyAndSourceCoding keeps the headings 1.1–1.3 of Layer 1, so the id is free at its head as well.

## C02 — The Summary's chain-law headline says F is an isometry for the profile distance, while 10.3 proves d(F x, F x′) = d_I(x, x′) only for pairs on a common chain, and F(zero) = const_0 only under the closure conditions on Q

The profile distance d_I is defined for any two filtrations on I (5.3), and the chain law says nothing about pairs that are not on a common chain, so "is an isometry" (line 10) claims more than 10.3 does. Say "is an isometry on pairs on a common chain", and add "for a predicate Q satisfying the closure conditions", which 10.3 needs for Q(zero) and Q(D_ξ x).

## C03 — The supplier contract for the quantile isometry points to a Check of Layer 5 that is not there

The line for `TauCeti.WassersteinSpace.isometry_quantileLp` (line 1312) says it is "used in the Checks of Layer 5: d_I(x, x′) = H(I)^(1/2)·W₂(μ^I_x/H(I), μ^I_(x′)/H(I))", but no Check of Layer 5 mentions the Wasserstein distance; the Checks of 5.2 use only the quantile declarations. The identity is true for I ≠ ∅ (substitute u = 1 − h/H(I) in ∫ (q_x − q_(x′))² dh and use the comonotone coupling), so either add it as a Check of 5.3 or drop the contract line.

## C04 — The negative control of 2.3 violates a second hypothesis

"f′ the indicator of one point of the slice" (line 233) is, as a function on Ω, the indicator of one point ext(a); its kernel is not supported on I when N is infinite (two points that agree with ext(a) on I but one of which differs from it off I are separated). The Check therefore does not isolate the counting hypothesis. Take f′ the indicator of {ω : ω|_I = a} for one a ∈ Ω_I with I ≠ ∅: its kernel is supported on I, its fibre counts are (#Ω_I − 1, 1) against (#Ω_I, 0) for a constant f, and no g exists.

## C05 — The lax-morphism inequality of 9.2 is located in a file that 9.2 does not cite

9.2 cites GM/BinaryGaussianModel.lean, SRI/BotLtStep.lean and the lax-morphism file of FM (line 1023). The first defines the column span and the integrated column rank, the second proves that the column filtration is an L² filtration with first moment the integrated column rank, and the third defines the image of a filtration under a lax morphism; the inequality icr(v, (φ∘y_i), β) ≤ icr(v, y, β) itself is the second theorem of SRI/AtTopGe.lean (line 30 of the worker's text of that file). Add that file to the locator of 9.2.

## C06 — Several statements are this roadmap's own and their locators point at files that do not state them

A reader who opens the cited file for these finds something narrower or nothing, and cannot tell a generalisation from a slip. I read: 6.2(a) (comparable values give associativity) is not in SRI/AtTopGe.lean, where only the split of 6.2(b) occurs, inside the proof of the monotonicity in ϱ and derived from cone identities; 2.4(b) (extension of a size-preserving injection) is not in PP/RenamingGroup.lean, which has the mixed-alphabet copies and an involution moving a finite set off another; the first clause of 8.6 (systems with no rows) is not in SRI/TendstoFstNormal.lean, which has the diagonal bound; the source's lift statements assume ϱ ≥ 0 (PP/BlockCopies.lean, lines 78 and 131) and its Layer 9 statements a field. All of these are correct as stated here (rows of the table below). The Conventions already announce the last two; say at 6.2, 2.4 and 8.6 which clause is the roadmap's own, as ContinuousRankLatticesAndFiltrations does at its 4.1 and 13.3.

## C07 — Roadmaps that exist only as plans are named as owners and consumers without saying so

"Scope and ownership" says that GaussianModelsFromPlanarPrices and its Part II "own" the existence of a binary model, and "Downstream consumers" lists RealisationOfMatrixRankFunctionalsPartII, GaussianModelsFromPlanarPrices, ArithmeticGaussianGeometries, ArakelovDegreesOnArithmeticGaussianGeometries, PrimePowerFiltrationSystems and HeightsOfFilteredBinaryFormsPartII with what each "uses". None of these is on main, in an open roadmap pull request or a package on the board; EntropyProfilesAndGaussianModelsPartII has a board folder with a target and no text. Say that they are planned and what they are planned to use, as ContinuousRankLatticesAndFiltrations does ("is planned to use"). The remark of 8.4 (line 900) that the representation theorem of Part II "uses only CA(Q, J), pair, scale and unit" describes a text not yet written and should be worded as a plan or dropped.

## N01 — "Filed numbering" and "the filed statements" (lines 54–56) are words about how the roadmap was planned; a reader a year on has no filed text. If the table stays, head it by what the left column is (the numbering used by the planned consumers), and have consumers cite the section numbers of this README.

## N02 — Four Checks use later sections that their `*Needs:*` lines do not list: 2.4 (4.7), 4.7 (5.5), 8.3 (9.6) and 8.4 (9.3). No cycle arises; mark each as used by the Check only.

## N03 — Two loose ends: the `*Needs:*` of 7.3 lists ContinuousRankLatticesAndFiltrationsPartII 7.2, which no clause of its route uses (d² = ∫ (s − t)² dν is 5.1(b) of the base roadmap); and the Sheppard Check of 10.3 divides by ‖x‖‖x′‖ without saying that both are nonzero.

## Questions for the author

- 9.7: the route recovers the rank of every column span at prescribed levels "by an induction on the number of rows, with the shifts of the remaining identity columns placed far below or above the level". I could check the derivative formula only in the one-row case (v = (1 1), labels const_0 and y: the left derivative of β ↦ E max(Y, β) is 1 − rank(y_β), as the formula 1 + rank(pr_j D) − rank(D) gives). Does the induction need the limit system's rank functions to be continuous in several levels jointly, and is "no rank measure μ_(z(a)) has an atom" enough for that?
- 7.4: the statement lets S_0, …, S_(n−1) range over Sub(ι) and then speaks of "the frames of families in 𝒲". Is the first class the set of fr(S) with all S_j ∈ 𝒲(ι)? I read it so (it matches the source's first class).

## Verified sound

**Dependency check.** Output of the gate on the design README:

    candidate: EntropyProfilesAndGaussianModels is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartII (the intake inserts it when its design is accepted)
    depcheck: 39 roadmaps, 147 edges, 0 problem(s)

No UPWARD or CYCLE line. Every supplier is on main or earlier in the merge order.

**Principles.** No route-specific shortcut (Layers 1–5 on every coordinate alphabet, lifts for every real shift, Layers 7 and 9 over every commutative ring with the ℚ-algebra hypothesis only where it is needed); nothing re-planned; no algorithm; a design has no Lean file, so no sorry'd data and no `set_option` arise. No machine path, pull-request number or HTML anchor in the README.

**Supplier citations** (every `*Needs:*` item citing another roadmap; ContinuousRankLatticesAndFiltrations read at the head of its open pull request, its Part II and RealisationOfMatrixRankFunctionals in their accepted designs on the board, the others on main; "base" = ContinuousRankLatticesAndFiltrations):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | ProbabilisticAndMetricNumberTheory §5.1a | yes | yes | labelEntropy, alphabet bound, additivity for independent labels |
| 3.2 | EntropyAndSourceCoding 1.1 | yes | partly | relabelling by injective maps and nonnegativity of conditional entropy are there; the equality case is the planned addition (C01) |
| 6.1 | base 1.3, 7.1, 7.2, 8.1 | yes | yes | 1.3(d) complete lattice; 7.1 the formula of ∗; 7.2(b) m(x ∗ y) = m(x) + m(y); 8.1(d) x ≤ y and m(y) ≤ m(x) give x = y |
| 6.2 | base 1.3, 3.3; Part II 4.2, 7.2 | yes | yes | 1.3(d) directed distributivity; 3.3(b) dilation, 0·x = const_0; 4.2(d) (a·x) ⊞ (b·x) = (a + b)·x; 7.2(b) ⊞ = ∗ |
| 7.1 | base 9.1, 9.2, 9.4, 10.2, 12.5, 13.3 | yes | yes | 13.3(a) mass 0 or 1; 12.5 closure is a finite-mass system |
| 7.2 | base 9.2, 10.2 | yes | yes | rectangle product; strict monotonicity, modularity, rank–nullity |
| 7.3 | base 1.3, 4.1–4.3, 5.1, 6.4, 7.1, 7.2; Part II 7.2 | yes | yes | 6.4(a) approximants with values ⊤, ⊥ and values of x; Part II 7.2 not used (N03) |
| 7.4 | base 12.3, 12.4 | yes | yes | 12.4(b) graded system and the lax map S ↦ ∏_j (S ∩ c_j^ι + c_(j+1)^ι) |
| 9.1 | RealisationOfMatrixRankFunctionals 1.3; base 3.1, 10.2, 10.3 | yes | yes | v[U] = Σ_i v_i·U_i, distinguished |
| 9.2 | base 1.2, 1.3, 3.1, 3.4, 4.3, 10.2, 10.3, 12.4; RealisationOfMatrixRankFunctionals 1.3 | yes | yes | 3.4 with C = 1 for a lax morphism; 12.4(a) t(φA) ⊆ φ(tA) |
| 9.3 | base 4.3, 5.2, 7.2 | yes | yes | 7.2(b) m(shift_c x) = m(x) + c·val(⊤), used at val(⊤) = 1 |
| 9.4 | base 1.2, 1.3, 3.3, 5.2, 7.1, 7.2, 8.1 | yes | yes | 1.2(c) joint Lipschitz bound; 10.2 images do not increase rank distance |
| 9.5 | base 3.3, 3.4, 7.1, 7.2, 8.1, 10.3; Part II 7.2 | yes | yes | 10.3 Checks: the power filtration a ↦ (z_a)^ρ |
| 9.6 | base 10.2 | yes | yes | rank–nullity |
| 9.7 | base 4.2, 10.2 | yes | yes | 9.7's Check cites RealisationOfMatrixRankFunctionals 3.2, which has the labelling by Λ ∪ {∗} that 9.7's conclusion supplies |
| 10.2 | base 4.1, 4.2, 5.1; Part II 7.2 | yes | yes | uniqueness of a finite measure with given quadrant values |
| 10.3 | base 4.3, 5.1, 10.2; Part II 4.1, 7.2 | yes | yes | 4.1(b) ⟨a·x, b·y⟩ = ab⟨x, y⟩; Check: GaussianTailsAndOrthantProbabilities 2.4 (Sheppard) is on main |
| 10.4 | base 4.1 | yes | yes | n = 2 uniqueness |

**Library declarations opened at the pins** (all present, in the files the contracts name). Mathlib: `Setoid.completeLattice`, `Setoid.ker`, `Setoid.comap`, `Setoid.le_def`, `Setoid.bot_def`, `Setoid.top_def` (`Order/Setoid/Basic.lean`); `Equiv.Perm`; `Nat.pairEquiv`; `Matrix.fromBlocks`; `Real.negMulLog`; `ConvexOn`; `Nat.Prime`; `ProbabilityTheory.uniformOn`; `ProbabilityTheory.gaussianReal`; `ProbabilityTheory.multivariateGaussian`; `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`; `MeasureTheory.tendsto_measure_of_null_frontier` and `MeasureTheory.ProbabilityMeasure.le_liminf_measure_open_of_tendsto` (`MeasureTheory/Measure/Portmanteau.lean`); `MeasureTheory.Measure.countable_meas_level_set_pos`; `MeasureTheory.ext_of_generate_finite`. Tau Ceti: the eight declarations of `TauCeti/InformationTheory/LabelEntropy.lean` (with `labelEntropy_nonneg_le_log_card` under `IsProbabilityMeasure` and `labelEntropy_pair_of_indepFun` as cited); `TauCeti.countablePartitionEntropy`; `MeasureTheory.Measure.quantile`, `MeasureTheory.Measure.upperQuantile` (defined as the infimum of {x : t < cdf μ x}, which is what the Check of 5.2 needs: sup {t : μ[t, ∞) ≥ h} equals inf {x : μ(x, ∞) < h}), `MeasureTheory.Measure.map_quantile_volume_Ioo`; `TauCeti.WassersteinSpace.isometry_quantileLp`.

**Sources: the sample.** The author flagged no locator as unverified. AAC26 is a Lean development; I read the cited files at the pinned commit (20 files, none with `sorry`). Line numbers are those of the worker's text of the named file.

| target | file read | what the source has | agrees? |
| --- | --- | --- | --- |
| 2.3 | PP/RenamingGroup.lean 89–91 | kernels supported on I, equal fibre counts on the slice, then a renaming g on I with f′ ∘ g = f | yes |
| 2.4 | PP/RenamingGroup.lean 99–101, 116–147 | (a) for a size-preserving σ fixing the complement of S, with both transport identities; mixed-alphabet copies as transports | (a) yes; (b) is the roadmap's own (C06) |
| 3.2 | PP/BlockCopies.lean 28–35 | nonnegativity, H(⊤) = 0, antitone, and Y supported on I, Y ≤ Y′, H(Y) ≤ H(Y′) give Y = Y′ | yes (H ≤ H(I) is added here, from the alphabet bound) |
| 4.2 | PP/PartitionPathsAndColumnAxioms.lean 79–88; PP/BlockCopies.lean 145 | F, the negative step, zero, dilation, sum, transport, lift, finite sums | yes |
| 4.4 | PP/BlockCopies.lean 53–81, 158 | each preservation statement; lifts for ϱ ≥ 0 | yes; every real ϱ is the roadmap's and holds (table below) |
| 4.5 | PP/BlockCopies.lean 86–141 | each law; the sum law of lifts for ϱ ≥ 0 | yes, same remark |
| 5.1 | PP/PartitionPathsAndColumnAxioms.lean 93–100 | entropy quantile as a supremum, pairing and distance as integrals over (0, H(I)] | yes |
| 5.5 | PP/PartitionPathNorm.lean 88–169 | norm with value 0 off finitely supported filtrations, each clause of 5.5 | yes |
| 6.2 | SRI/AtTopGe.lean 34–41; SRI/StepsClosed.lean 55–66 | the split of (b) inside a proof; the distributive criterion applied to independent classes | (b) yes; (a) is the roadmap's own (C06) |
| 7.1 | GM/Closed.lean 27–36, 114–121 | closed classes, generated families and their closures are closed, independence, symmetry | yes |
| 7.4 | GM/HSInf.lean 69–178; GM/LowSub.lean 75–162 | frames closed when all c_j ∈ 𝒲, graded images closed, independence, gr commutes with +, ∩, images, preimages on 𝒲′ | yes |
| 8.3 | PP/PartitionPathsAndColumnAxioms.lean 156–175 | the seven axioms with the admissibility hypotheses 8.3 states | yes |
| 8.5 | PP/BlockCopies.lean 211–223 | the closure conditions, and both predicates satisfy them | yes |
| 8.6 | SRI/TendstoFstNormal.lean 116–118 | the diagonal bound | yes; the no-rows clause is the roadmap's own and holds |
| 9.2 | SRI/BotLtStep.lean 22–48; SRI/AtTopGe.lean 30 | L² filtration under the unit-column condition, total rank card ρ at mass 1, icr = first moment; lax inequality | yes; locator incomplete (C05) |

**Adversarial pass** (values computed on each side; ✓ = holds).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.3(a) | I = J; P = ⊤; P = ⊥ with J = I = {0} | I = J: both sides P. P = ⊤: π^J ⊔ π_I = π_(I∖J), by the point equal to ω′ on J and ω elsewhere. P = ⊥: left π_({0}), right ⊥ | ✓, support needed as the Check says | none |
| 1.3(b), (c) | I = I′ = {0}, P = π_({0}), P′ = ⊤; empty family | left π^({0}), right ⊥; empty family ⊥ = ⊤ ⊓ π^∅ | ✓ | none |
| 2.1 convention | size 3, cycle 0→1→2→0, classes {0, 1}, {2} | g·Y = {1, 2}, {0}; comap along g gives {0, 2}, {1} | ✓ | none |
| 2.2 | I = ∅; binary I = {0}, {0, 1} | only the identity; orders 2 and 4! = 24; (d) for J ⊇ I and J disjoint from I checked on π_J and π^J | ✓ | none |
| 2.3 | f = ω_0, f′ = ω_1 on {0, 1}; Check's control | swap gives f′(gω) = ω_0; control violates support as well | ✓; C04 | C04 |
| 2.4 | r_σ r_τ; π_J transport; sizes 2 and 3 exchanged | r_σ r_τ(ω) = ω ∘ (στ)⁻¹; r_σ·π_J = π_(σ(J)); no map of Ω | ✓ | none |
| 3.1–3.2 | size 3 with classes {0, 1}, {2}; π_({0,1}) < π_({0}); ⊥ < π_({0}) on I = {0} | (2 log(3/2) + log 3)/3; 2 log 2 > log 2; log 2 = log 2 with ⊥ not supported | ✓ | none |
| 3.3 | Y = Y′ = π_({0}), I = I′; π^({0}) on {0} ⊂ {0, 1} | log 2 ≠ 2 log 2; 0 ≠ log 2 | ✓ controls | none |
| 4.1 (vii) | I = {0}: ⊥, π_({1}), ⊤ | x^I_0 = ⊤, ⊤ ⊓ π^({0}) = π^({0}) ≠ π_({1}) | ✓ | none |
| 4.2 | N_I(⊤), I = {0}; restriction of a lift | levels ⊥, π^({0}), ⊤; restricted π_({0}) for t ≤ −1, ⊤ after; (P ⊓ π^I) ⊔ π_I = P | ✓ | none |
| 4.4 | sums across t = 0; ϱ = −1; empty family | x_j(s) ≤ π^(A_j) ≤ π_(A_k) ≤ x_k(t) for j ≠ k, s ≤ 0 < t; L_(−1) zero = N_I(⊤), L_(−1) F(π_I) = zero; empty sum is zero on ∅ | ✓ for every real ϱ | none |
| 4.5 | sum law at ϱ = −1 on {0}, {1}; D_ξ L_ϱ | F(π_0) + F(π_1) = F(π_({0,1})); both sides zero; x^I_(t/ξ − ϱ) on both sides | ✓ | none |
| 4.7 | ι_0 = ι_1 = id, w = 1/√2; copy against transport at t ≤ 0 | T_W x = D_(1/√2) x, norm ‖x‖/√2; both relate points agreeing off ι(I) through the trace of x^I_t | ✓ | none |
| 5.1–5.2 | F(π_I), N_I(⊤) on I = {0}; I = ∅ | q = 1, μ = (log 2)·δ_1; q = −1; H(∅) = 0 and every integral is 0 | ✓ | none |
| 5.3 | F(π_I) against N_I(⊤); F(Y), F(Y′), Y ≤ Y′ | pairing −log 2, d² = 4 log 2; min(H(Y), H(Y′)) = H(Y′) | ✓ | none |
| 5.4 | J = {0}, I = {0, 1}, F(π_J), N_J(⊤) | −log 2 over J; over I the levels π_({0}), π_({1}) are incomparable and the pairing is 0; with a common chain over I, h_x(t) ≤ h_(x′)(0) for t > 0, so no cross term | ✓ | none |
| 5.5 | ‖x‖ = 0; one block with q_0 = 2 | h = H(I) for t ≤ 0 and 0 after, strictness gives zero; 2·(1/2)·‖x‖² | ✓ | none |
| 5.6 (headline) | chain π_I < π_({0}) < ⊤; chain π_I < ⊤ | (0, 1)·(0, 1)·(log 2, log 2) = log 2 and (0, 1)·(−1, −1) = −log 2; coarse chain gives 0 ≠ log 2 | fails for a chain missing a level | R02 |
| 6.1 | three lines in K² | (x ∗ y) ∗ z = shift_1(1_(ℓ₃)), x ∗ (y ∗ z) = shift_1(1_(ℓ₁)), values ℓ₃ ≠ ℓ₁ at 3/2; hypothesis: ℓ₃ against 0 | ✓; proof steps checked | none |
| 6.2 (headline) | z = const_c; a = 0 | both sides shift_((a+b)c)(y); 0·z = const_0 with values ⊤, ⊥ | ✓ | none |
| 7.1–7.2 | S = T = W; S = U = ℓ in K² | mass = mass²; 1/2 ≠ 1/4; the four identities by rank counts, e.g. rank t(S ∩ U^ι) = (rank S − rank(S ∩ ker t))·rank U = rank(tS ∩ U^κ) | ✓ | none |
| 7.3(b), (c) | z = z′ = const_c; expansion | d unchanged, cross term 0; ∫ ((s − t) + (u − w))² = d² + d² + 2(m(y) − m(y′))(m(z) − m(z′)) at mass 1 | ✓ | none |
| 7.4 | n = 1; ranks in gr_C | gr_C(M) = M; mass Σ_j (rank c_j − rank c_(j+1)) = 1; rank gr(S ∩ S′) = rank(S ∩ S′)·Δ_j on both sides | ✓ as far as computed | question |
| 8.2 | v = (1 1); v = (2); ρ = ∅; a zero row | E ≤ log 2 with equality at 1/2; log 2; Σ sh = 0; no allocation | ✓ | none |
| 8.3 (sampled) | F = const_0; block system | for F ≡ const_0, icr(Id(x, β)) = Σ_j β_j since m(const_0) = 0, and labels do not enter, so move and context hold; admissibility of [s u; 0 s′] is not automatic (needs u = 0 at the unit columns of s′) and is assumed | ✓ | none |
| 8.4 | v = (0); (prime) on Id; (scale) against (pair) | no row allocation; ℓ·e_i is not a unit column, so (prime) does not contradict (diag); ξϑ + G(ξd, ξϑ) = ξ(ϑ + G(d, ϑ)); G(1, 0) = 1/√(2π) ≈ 0.399 | (star) vacuous as written | R01 |
| 8.5 (sampled) | swap on "filtration on {0}"; nonnegative under sums | F(π_({0})) ↦ F(π_({1})); join of ⊥ is ⊥ | ✓ | none |
| 8.6 (sampled) | ρ = ∅; s = (1 1) | 0 ≤ f(s) ≤ 0 through the empty identity; max(β_1, β_2) ≤ f(s) | ✓ | none |
| 8.7 | block matrices C, C′, X | p·C = C′ with p⁻¹ integer; C′ = X·q column by column with equal labels and shifts; Σβ + f(s) ≤ f(s′) + Σ f(T_i) + Σβ | ✓ | none |
| 9.2 (sampled) | v = (0); ρ = ∅; lax φ | integrand −1 on (−∞, 0); icr = 0; v[φ∘U] ⊆ φ(v[U]) of equal rank | ✓ | C05 |
| 9.3 | y = y′ = const_0 | max(0, ϑ) both ways | ✓ | none |
| 9.4 | ξ = 0; convexity | D = const_0 on W^ρ, icr = 0; a = λ(u + β_i) gives level u in both D^β and D^(β′) | ✓ | none |
| 9.5 (headline) | z = const_c; equality case | both sides icr + card(ρ)·c; z_b^ρ ∩ D_c ⊆ E_(b+c) by the fourth identity of 7.2 and left-continuity of E | ✓ | none |
| 9.6 | ℤ/2 over ℤ | icr((1 1)) = 1, icr((1 2)) = 0 | ✓ | none |
| 10.1–10.2 | p = 0; p = q = r = 0 | q arbitrary, r = ‖x′‖; δ_0 and const_0; d² = (p − q)² + r² | ✓ | none |
| 10.3 (headline) | dilation; ϑ identity; ρ = ±1 in Sheppard | d(F(D_ξ x), ξ·F x)² = 2ξ²‖x‖² − 2ξ·ξ‖x‖² = 0; ∫ max(s, t + ϑ) dγ = ϑ + G(d, ϑ); 1/2 and 0 | ✓ on common chains | C02 |
| 10.4 | γ = 0; μ_i = δ_(−1/i, 0) | all orthant masses tend to 0; orthant mass 0 against 1 at the limit, which the route avoids | ✓ | none |

**Duplication audit.** Searched the open roadmaps and main, by object, for: coordinate alphabets and partition paths, the renaming group, entropy profiles, column systems and integrated column ranks, associativity of the convolution of filtrations, identification of a measure by closed orthants, and the equality case of entropy under relabelling. None is stated elsewhere. Finite-label entropy is cited (ProbabilisticAndMetricNumberTheory §5.1a and Tau Ceti), quantiles and Sheppard's formula are cited, and independence of generated families is cited from ContinuousRankLatticesAndFiltrations 13.3 and extended. Layer 6 belongs with the convolution laws of ContinuousRankLatticesAndFiltrations 7.2; that roadmap is still an open pull request, so stating it here in a layer of its own, with the sentence saying where it belongs, is the right place. No id this README cites is dropped by an open pull request, and no open pull request changes this roadmap.

Overlap check: read ContinuousRankLatticesAndFiltrations (open), EntropyAndSourceCoding (main and its open revision), ChannelCoding, InformationTheoreticCryptography; shared objects: laws of convolution (owner ContinuousRankLatticesAndFiltrations, Layer 6 here says so), independent families (owner ContinuousRankLatticesAndFiltrations 13.3; closed classes are this roadmap's), entropy under relabelling (owner EntropyAndSourceCoding, by the planned addition), finite-label entropy (owner ProbabilisticAndMetricNumberTheory §5.1a). ContinuousRankLatticesAndFiltrations names "partition paths and Gaussian models" as outside itself, so no object has two owners.

**Completeness.** Every layer has its Dependencies, every target a `*Needs:*` line and a locator; the three outlined routes (7.3(a), 7.4, 9.7) are named in the Conventions with the step that carries the difficulty. The organisation is the roadmap's own: the source is a tree of Lean files, and its folders spread over the layers (PP over Layers 1–5 and 8, SRI over 6, 8 and 9, GM over 7, 9 and 10, CLM over 10).

**Headline theorems.** Gram formula (5.6), associativity along a chain (6.2), box inequality (9.5), Gaussian chain law (10.3). There is no Lean file at the design stage, so the statability and padding checks do not apply yet.

Downstream use: consequences of the chain law (10.3; taken from the Summary and from the consumers' list), 7 clauses: predicate Q with closure conditions → 8.5; map F into L² filtrations of a mass-one system → base 3.1, 10.1, 10.3; chain law → 10.1; common chain over I → 4.1; pairings and d_I → 5.3, 5.4; cone pairing and norm → Part II 4.1, 7.2; icr_F(T(x, x′, ϑ)) and G → 9.1, 8.1, 8.4.

Downstream use: box inequality (9.5), 6 clauses: integer v with the unit-column condition → Conventions, 8.1; L² filtrations of a mass-one system → base 10.3; z ∗ y_i → base 7.1; icr → 9.1, 9.2; m(z) → base 4.3; independent closed classes → 7.1.

Downstream use: Gram formula (5.6), 5 clauses: filtrations on I → 4.1; common chain → 4.1; the chain Y_i → no provider ties it to x and x′ (R02); ξ_i → 5.6; H_I and strict decrease → 3.1, 3.2.

**Copyright.** The README's prose is its own; the source is Lean code and has no prose to follow. I set 20 statements (the 15 sampled and 3.3, 5.3, 5.6, 7.2, 8.4) beside the source's declarations: same mathematics, no shared sentences. Nothing is taken over as a table or a list.

Source independence: 20 passages compared with 1 source, none shared; largest share AAC26, 47 of 47 locators; contents compared with AAC26 (its folders against the layers): independent.

Research link: none found. The README names no published result or line of research that its headline targets belong to, lead to or are used by; its only source is the machine-written Lean development AAC26, and its consumers are planned roadmaps of the same family.

## Not verifiable

- Elaboration: not available (a design has no Lean file, and this lane does not elaborate).
- The outlined routes of 7.3(a) (passage from finite-step filtrations to all), 7.4 and 9.7 were not checked beyond the instances in the table; their statements agree with the source's statements where I read them (GM/Closed.lean 145–150, GM/HSInf.lean). The source file cited for 9.7 was fetched and not read in detail (9.7 is not in the sample).
- Ownership against open pull requests was checked through the search of the open roadmaps at their heads; planned roadmaps that exist only as targets cannot be read.

## Source issues

- none

## For the human reviewers

- **Scope.** The only source is AAC26, a machine-written, unrefereed Lean development (`packages/EntropyProfilesAndGaussianModels/sources.toml`); no refereed source states the headline theorems, and the README names no published result they serve. Its consumers are planned roadmaps of the same family.
- **Licence.** AAC26 is Apache-2.0, read from an author's repository. The axiom labels of 8.3–8.4 (add, diag, mono, triangular, move, context, raise, prime, le, star, unit, scale, convex, pair) coincide with field names in its PP/PartitionPathsAndColumnAxioms.lean.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "17f357d302dbaea6672403df8ee687d551957c4a", "job": "REV-DESIGN-EntropyProfilesAndGaussianModels", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
