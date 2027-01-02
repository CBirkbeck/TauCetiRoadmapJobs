<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50428#issuecomment-8310275645 -->
Review (claude) of 3b32811

Verdict: needs_changes

**Source independence:** 10 passages compared with 2 sources, none shared; largest share OAI26AHPIlib, 27 of 36 locators (7 citations naming 20 files, against 9 of OAI26AHPI); contents compared with OAI26AHPI (7 subsections of its Section 6) and with the file list of the OAI26AHPIlib folder: independent.

**Research link:** The sections are the vocabulary of positive Hermite interpolation (OpenAI, 2026, Theorem 6.4) and its use for interpolation at the zeros of Artin L-functions (Corollary 6.5); the README's Summary names the leading-term theorem for L-functions of abelian varieties as end goal. Rests on the README and OAI26AHPI §6.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): every headline and central notion is carried by the OpenAI collection (github.com/openai/math, manuscript and Lean files, unrefereed), which meets the tests of published mathematics, personal mathematics and importance. Field: real and complex analysis, mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Summary asserts that the bounded families form a Fréchet space for every real normed space V, which fails when V is not complete

   A reader of the opening takes away that 𝓔_a(J; V) is complete for any normed V, and the Summary is the part a consumer reads first and quotes. The sentence is in the second paragraph of the Summary (line 5): "For real a and a real normed space V, a family … is *bounded in 𝓔_a* when …; the best bounds are seminorms, the bounded families form a Fréchet space, and for a > 0 their transforms … are holomorphic on |Re z| < a." No completeness of V is assumed there.

   The statement the layers make is 1.1(f), "For complete V, every real a and every set of labels J, 𝓔_a(J; V) is a Fréchet space", and the last Check of 1.1 gives the counterexample to the unqualified form: for V not complete and a Cauchy sequence (v_n) in V without limit, the constant functions x ↦ v_n are bounded in 𝓔_0, with ‖v_n − v_m‖_(0,k) = ‖v_n − v_m‖ → 0 for every k (all derivatives of order ≥ 1 vanish), and a limit g in 𝓔_0(V) would satisfy g(x) = lim v_n ∈ V pointwise. So the space of the Summary is metrizable and locally convex but not complete.

   The smallest change: write "and, for complete V, the bounded families form a Fréchet space". On the refuting instance this is then silent, and on V = ℝ or ℂ it is 1.1(f).

**Summary.** The design carries the filed text faithfully, its three supplier sections exist on main and state what is used, every cited library declaration exists at the pins, and the mathematics of the six sections survived the computed pass. One finding blocks: the opening Summary says the bounded families form a Fréchet space for an arbitrary real normed space V, which is false without completeness of V, as the design's own Check in 1.1 shows. There are three small corrections and one format note, none blocking.

## C01 — The Summary takes transforms of families with values in an arbitrary V, but the transform is defined for scalar functions only

In the same sentence (line 5), "for a > 0 their transforms f̂(z) = ∫ e^(zx) f(x) dx are holomorphic on |Re z| < a" refers to families ℝ → V for a real normed space V, where e^(zx) f(x) has no meaning for complex z. 1.1(a) and the Conventions define f̂ for f : ℝ → ℂ, with real families read as complex, and the holomorphy statement of 1.1(d) is for complex families. Writing "and for a > 0 the transforms of scalar families … are holomorphic" makes the sentence the one 1.1(d) states.

## C02 — The null-sphere lemma cited in 2.5 assumes a nontrivial space, while 2.5(c) admits the zero space

The route and the *Needs:* line of 2.5 cite `MeasureTheory.Measure.addHaar_sphere`. At the pin (Mathlib, `Mathlib/MeasureTheory/Measure/Lebesgue/EqHaar.lean`) it reads `theorem addHaar_sphere [Nontrivial E] (x : E) (r : ℝ) : μ (sphere x r) = 0`, whereas 2.5(c) is stated for every finite-dimensional real normed space, including E = 0 (where the statement is true: the sphere of radius s > 0 is empty and h(0) = f(0)). The lemma that covers the use as stated is the one just above it in the same file, `MeasureTheory.Measure.addHaar_sphere_of_ne_zero (x : E) {r : ℝ} (hr : r ≠ 0)`, with no nontriviality hypothesis; s > 0 supplies r ≠ 0. Cite that one in the route, on the *Needs:* line and in the Mathlib contract.

## C03 — The one *Needs:* line of 1.1 puts the three supplier roadmaps before clauses that do not use them, and the layer's Dependencies does not say which clause needs which

1.1 holds six lettered clauses with different needs, under one *Needs:* line (line 87), and the Dependencies paragraph of Layer 1 (line 182) says only "1.1 uses ProbabilisticAndMetricNumberTheoryPartII §2.5, MellinTransformOnWeightedSpaces §1.2 and AutomorphicSpectralTheory §0.12". By the routes written, (a) uses ProbabilisticAndMetricNumberTheoryPartII §2.5 only to name the transform, (b) and (c) use no roadmap at all, (d) uses ProbabilisticAndMetricNumberTheoryPartII §2.5 and MellinTransformOnWeightedSpaces §1.2 (and offers a route through Tau Ceti's dominated-integral lemmas beside them), (e) uses AutomorphicSpectralTheory §0.12 and 1.1(f), and (f) uses Mathlib alone. An implementer of the seminorm rules and the cutoffs would read the section as waiting on three roadmaps. The section number must stay (the family cites its clauses by letter), so the repair is one sentence in the Dependencies paragraph saying which clauses use which supplier section, as the paragraph above.

## N01 — A comparison with the library's half-line notion would help a reader who searches for it

The pinned Tau Ceti has `TauCeti.IsSmoothExpDecay` (`TauCeti/Analysis/MellinTransform/NormalizedContinuation.lean`): f : ℝ → ℂ smooth on [0, ∞) with every derivative decaying exponentially at +∞, with no fixed rate, no two-sided weight and no seminorms. It is another notion than 𝓔_a; one clause beside the other comparisons in Scope and ownership would say so.

## Questions for the author

- The Summary and Downstream consumers name LeadingTermsOfLFunctionsOfAbelianVarieties and eight parts of the family (ContactAndRecoveryOnCharts, WidthsOfTwistsAndNumericalRiemannRochPartIII and PartIV, DisplacementAndTestsForFramesAndSharpPairsPartII, SwitchesAndEquationsPreservingIntersectionLengthsPartIII, SectionTestsAndAssemblyOfRigidOperatorPresentationsPartVI, SystemsOfRelationsAndRecoveryFromShortEdgesPartIII, DepthCutoffsAndFaceCohomologyPartIII). I found none of them on main, among the board's packages or among the open roadmap pull requests; they come from the filed text. Would "the parts … that use this one include" read better as a statement of what is planned, until one of them exists?

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary, Fréchet sentence | V an incomplete normed space (finitely supported sequences with the sup norm), v_n = (1, 1/2, …, 1/n, 0, …), a = 0 | ‖v_n − v_m‖_(0,k) = ‖v_n − v_m‖ = 1/(min(n,m)+1) → 0; the only candidate limit (1/i)_i is not finitely supported | false without complete V | R01 |
| 1.1(a) seminorm, weight | 1/cosh at a = 1, a = 3/2; J = ∅; constant 1 | sup 2/(1 + e^(−2\|x\|)) = 2, not attained; e^(3\|x\|/2)/cosh x → ∞; 0; in 𝓔_a iff a ≤ 0 | holds | none |
| 1.1(a) `Seminorm.weightedSup` | weights e^(−a\|x\|), index (j, l, x) | value ⨆ ‖L_i f‖/w_i = sup e^(a\|x\|)‖f_j^(l)(x)‖; empty index gives ⨆ ∅ = 0 in ℝ | agrees with the pinned definition | none |
| 1.1(b) bilinear rule | l = 1, 2: Σ_i C(l, i) | 2, 4 ≤ 2^k; p(g) = 0 forces g = 0, so 0·∞ does not arise falsely | holds | none |
| 1.1(b) translation | a = −1, f = e^x, t ≤ 0; inequality e^(a\|x\|) ≤ e^(\|a\|\|t\|) e^(a\|x−t\|) for a < 0 | ‖e^x‖_(−1,0) = 1, ‖τ_t e^x‖ = e^(−t) = e^(\|t\|); reduces to \|x − t\| − \|x\| ≤ \|t\| | holds, factor attained | none |
| 1.1(b) 1/cosh recursion | n = 1, 2 | P_1 = −u, P_2 = 2u² − 1; (1/cosh(ax))″(0) = −a² = a² P_2(0) | holds | none |
| 1.1(c) plateau | s_(−q′,−p′)(−x) against 1 − s_(p′,q′)(x); (p, q, p′, q′) = (−1/2, 1/2, −1/2, 1/2) | (q′ − x)/(q′ − p′) = 1 − (x − p′)/(q′ − p′); difference 0, plateau 1/4 at 0 | holds; q ≤ p′ needed | none |
| 1.1(c) cutoff headline | k-th order Leibniz for (1 − χ_T) f; T = −5, b < a; χ_(−1/2)(0) | ‖f − χ_T f‖_(a,k) ≤ (1 + 2^k·2^k c(k,1)²)‖f‖ = κ_k‖f‖; on the support \|x\| > T so e^((b−a)\|x\|) ≤ e^((b−a)T), and for T < 0 it is ≤ 1 ≤ e^(−5(b−a)); s(1/2)² = 1/4 | holds | none |
| 1.1(d) signs against the suppliers | 1_[0,1] and its translate by 1; `TauCeti.integral_laplace_conj`; `TauCeti.hasLaplace_cexp_mul_smul_iff` | (e^(2z) − e^z)/z = e^z (e^z − 1)/z; at s = −z: ∫ e^(zx) conj f = conj f̂(conj z); e^(cx) f at −z ↔ f at −(z + c) | e^(cz), conj and shift as stated | none |
| 1.1(d) family bounds | 1/cosh, a = 1, b = 0, z = 0 | π ≤ 4; π³/4 ≈ 7.752 ≤ 2·2!/1³·2 = 8; 2π ≈ 6.283 ≤ 2·3·2 = 12; Σ_l C(k,l) 2^(k−l) = 3^k | hold | none |
| 1.1(d) Fourier normalisation | 1/cosh at x = 0 | f̂(iy) = π/cosh(πy/2); (2π)⁻¹·π·2 = 1 = f(0) | holds | none |
| 1.1(e), (f) | a = −1, u_n = 2^(−n) e^x; V incomplete | ‖u_n‖_(−1,k) = 2^(−n) summable, sum 2e^x ∈ 𝓔_(−1), pointwise bound 2^(−n) e^(\|x\|) summable at each x; constants without limit | (f) for all real a; completeness needed | none |
| 1.2(a), (b) kernel headline | indicator of ℤ at t = 0; {1/n}; m = 0; D = 0 | kernel sum 1/4 + 2(π²/6 − 5/4) ≈ 1.0399; κ = 16(log 2/4 + 2(0.93755 − log 2/4)) ≈ 27.23, bound 2κ ≈ 54.46; no constant; every D; D = 0 forces m = 0 | holds | none |
| 1.2(b) amalgam estimate | tile y ∈ t + n + Q; v(t) = 0; α = β = 1/2 in α + β ≤ 4αβ | t − y ∈ −(n + Q), μ(t + n + Q) ≤ C D v(t) w(n); μ = 0 and both sides 0; 1 ≤ 1 | holds | none |
| 1.2(b) constants | sup over [n, n+1) of W^(−2), n = 0, −1; 4·4·Σ | 1/4 ≤ 1; 1/4 ≤ 4/9; 16 Σ log W(n)/W(n)² = κ | holds | none |
| 1.3(a) ball form | C = 0; C = −1/2, E = {T}; R = (2C + 1)L/2 | both forms say [T − R, T + R] ⊆ E for R ≥ 1/2; radius R/0 = 0, ball form holds and the definition fails; R − L/2 = CL | C ≥ 0 needed, stated | none |
| 1.3 Check, manuscript example | ⋃[4^μ, 2·4^μ], T = 0, L ↓ 4^(μ−1) | least centre 4^μ + L/2 < 4.5 L, ratio → 4.5, not attained | best constant 9/2; the manuscript's 5 admissible | none |
| 1.3(c) banks | μ < μ′; case \|T\| ≥ 6·16^μ; case replaced μ′ = μ + n; n = 2, T = 100 | 16^(μ′) − 2·16^μ ≥ 14·16^μ ≥ 14; \|x\| ≥ 2\|T\|/3 ≥ \|T\|/2 + 1 as \|T\| ≥ 6; 16^(μ′) − \|T\| ≥ \|T\|/2 + 1 from \|T\| < (6/16)16^(μ′); [98, 99], [−412, −156], [68, 84], [−8092, −3996], gap 14 | holds; \|u − T\| ≤ 1.5·16^(3n) L | none |
| 1.3(d) converse | ℤ: closed ball of radius 0.95 about 1 in that of radius 1.9 about 0; seminormed: point u + r(u − T)/‖u − T‖ | {1} ⊆ {−1, 0, 1}, 1 > 0.95; ‖u − T‖ + r ≤ R | fails in pseudometric spaces, holds in real seminormed spaces, as stated | none |
| 1.4(a), (c), offsets headline | J = {1, 2}, m = 1_{0}, (ψ, ψ) and (ψ, 0) against (0, 0), ψ = 1/cosh | differences 0 = 0, offset π; π ≠ 0 | as stated | none |
| 1.4(e) no decay | f = 1/(1 + x²) | f̂ = π e^(−\|Im z\|) on iℝ, 0 off it; deriv f̂ ≡ 0 (discontinuous on iℝ, locally 0 off it), so f̂^(k)(0) = 0 for k ≥ 1; f̂(0) = π real | (e) applies where (c) does not; `deriv_conj_conj` has no hypothesis at the pin | none |
| 1.4(d) evenness | node y = 1 only, v̂(i) = f̂(i), v̂(−i) = 0 | (Re v)^(i) = (v̂(i) + conj v̂(−i))/2 = f̂(i)/2 | evenness needed, stated | none |
| 2.5(a), majorant headline | f = 1_{0}, d = 1; f(x) = x, ρ even | S_s f = 1_(−s,s), h(0) = 1, h > 0 iff \|x\| < 2s, at 3s/2 f = 0 on the s-ball; S_s f = x + s, h = x + s | radius 2s sharp; h ≥ f | none |
| 2.5(b) | ρ(u) = r⁻¹ψ(u/r); f = 1_[0,1], r = 1; f = e^(−a\|x\|) | support in the closed r/4-ball, unit mass, ∫\|ρ^(n)\| = r^(−n)∫\|ψ^(n)\|; S = 1_(−1/4,5/4), h = 1 on [0,1], 0 off (−1/2, 3/2); e^(a\|x\|)h ≤ e^(ar/2) ≤ e^(ar) | holds | none |
| 2.5(c) | E = 0, Haar = c δ_0 | ρ(0) = 1/c, h(0) = f(0), sphere of radius s empty | holds; the cited sphere lemma does not cover it | C02 |
| 3.6(d) | 1/cosh; 1/(1 + x²); e^x/cosh 2x; f = 0; f not a.e. measurable | (−1, 1); {0}, empty interior; (−3, 1); ℝ; strip empty on both sides | holds | none |

## Verified sound

- **Principles.** No route-specific shortcut, no re-planned roadmap, no algorithm, no `set_option`; there is no `Suggested.lean` at this stage. `design/plan.json` has `"gaps": []`, and the README has no `gap:` token and no "must provide" line.
- **Sources, the seeded sample.** Sections 1.1, 1.2, 1.3, 1.4, 2.5 and 3.6 (all six sections). OAI26AHPI: Definitions 6.1, 6.2 with (6.1), 6.3 with (6.2) and the example with constant 5 are on printed p. 22 (OAI26AHPI lines 1192–1220; running head "22" at line 1171), Theorem 6.4 and Corollary 6.5 on p. 23 (lines 1223–1251). The hypotheses the README attributes to the manuscript (J finite and nonempty, a > 0; discrete symmetric nodes; E closed, C ≥ 1; 0 < a < B in Theorem 6.4) are the manuscript's. OAI26AHPIlib: I read twelve files of the folder at the recorded commit (Decay, DecayBasic, DecayExp, Laplace, Inversion, Window, Continuous, Interpolation/Match, Sparse, Room, InterpolationUpper, CommonStep); 80 cited declaration names were looked up and all exist; none of the files contains `sorry`. Statements compared with the README: `LogSparse`, `ZeroGap`, `kernelC`, `sum_kernel`, `tsum_kernel`; `Room`, `Room.shift`, `bank`, `bankConst`, `room_bank`; `SameJet`, `JetMatch`, `jets`, `clusters`; `smoothHull`, `smoothHull_iteratedDeriv_le`, `decay_smoothHull`; `LaplaceAt`; `cutCost`, `norm_tail`; `DecayLimit`, `DecaySeries`; `sech_iterated` (which states only a smooth function of tanh, as the README says). No flagged-unverified locator was left by the author.
- **Library names.** All 54 backticked library names of the README resolve at the pins, each in the library the README assigns it to; the additive forms `MeasureTheory.integral_sub_right_eq_self`, `MeasureTheory.integral_neg_eq_self` and the additive form of `IsOpen.mul_left` are generated from `integral_div_right_eq_self`, `integral_inv_eq_self` (`Mathlib/MeasureTheory/Group/Integral.lean`) and `IsOpen.mul_left` (`Mathlib/Topology/Algebra/Group/Pointwise.lean`). Statements opened: `TauCeti.HasLaplace`, `TauCeti.integral_laplace_conj`, `TauCeti.hasLaplace_cexp_mul_smul_iff` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`); `Seminorm.weightedSup`, `Seminorm.weightedSup_apply` (`TauCeti/Analysis/Normed/Module/Seminorm/WeightedSup.lean`); `HasCompactSupport.iteratedFDeriv_convolution_left` (`TauCeti/Analysis/Calculus/ContDiff/Convolution.lean`); `Real.smoothTransition.one_sub`, `.iteratedDeriv_eq_zero_of_notMem_Ioo`, `.exists_forall_norm_iteratedDeriv_le` (`TauCeti/Analysis/SpecialFunctions/SmoothTransition.lean`); `deriv_conj_conj`, `iteratedDeriv_const_mul_field`, `ProbabilityTheory.integrableExpSet`, `ProbabilityTheory.convex_integrableExpSet`, `MeasureTheory.Measure.finite_const_le_meas_of_disjoint_iUnion`, `MeasureTheory.Measure.addHaar_sphere` (Mathlib). The hypotheses the contracts record for them are the ones they have, C02 aside.
- **Supplier citations.** All three suppliers are on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProbabilisticAndMetricNumberTheoryPartII §2.5 | yes | yes | two-sided `HasLaplace f s z volume`, holomorphy on strips under the supremum hypothesis (met on the strip by (e^(−ct) + e^(−dt))‖f‖), Mellin adapter, translation e^(−sc); at s = −z the signs agree |
| 1.1 | MellinTransformOnWeightedSpaces §1.2 | yes | yes | logarithm rule for all derivatives on a < Re s < b; with g(u) = f(log u), mellin g (z) = f̂(z) and the rule gives ∫ x^k e^(zx) f |
| 1.1 | AutomorphicSpectralTheory §0.12 | yes | yes | unordered sums of absolutely seminorm-summable families in a quasi-complete Hausdorff locally convex space; applied to a complete one |

- **Supplier order.** The dependency check:

      candidate: PositiveHermiteInterpolation is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
      depcheck: 159 roadmaps, 1121 edges, 0 problem(s)

  The section check:

      sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  No upward citation, no cycle; none of the roadmaps that may not be cited is cited. MellinTransformOnWeightedSpaces §1.2 itself needs ProbabilisticAndMetricNumberTheoryPartII §2.5, which creates no cycle with this roadmap.
- **Duplication, by object.** Searched on main and at the open heads: "corkscrew" (no match), amalgam estimates (group-theoretic amalgams only, and the unweighted norm of TimeFrequencyAnalysis §5.5 that the README names as a comparison), "local supremum" and "smooth majorant" (other notions), the weight e^(a|x|) (moment conditions only, no function space), abscissae and strips of absolute convergence. In the pinned libraries: no space of smooth functions with a two-sided exponential weight; `TauCeti.IsSmoothExpDecay` is a half-line notion (N01); the corkscrew lemmas of Tau Ceti are small-scale conditions at frontier points, as the README says. The overlap report lists no other pull request changing this roadmap, no dropped id and no second copy.
- Overlap check: read LaplaceTransformConditionalConvergenceAndAbscissae, ArithmeticDirichletSeriesPartII, AsymptoticExpansions; nothing shared (the first owns the one-sided abscissae of the improper transform and leaves the two-sided transform to ProbabilisticAndMetricNumberTheoryPartII §2.5; the second owns the one-sided `HasLaplace`; the third owns holomorphy on a half-plane for one-sided integrals; the two-sided strip of 1.1(a) and 3.6 is stated by none).
- **Completeness.** Every section has hypotheses, a locator, a *Needs:* line and a status; every layer has Examples and Dependencies. All 22 Checks and the 4 layer examples were recomputed and are true, and each separates the stated object from a named wrong variant. The organisation is the roadmap's own: all of Layer 1 lies inside one subsection (6.1) of the manuscript, and the layers map onto no run of its sections.
- **Headline theorems.** Cutoffs (1.1(c)), kernel bound (1.2(b)), offsets (1.4(e)), smooth majorants (2.5(a)); each is stated in a layer with the Summary's hypotheses. All four are statable at the pins with a few definitions with real bodies; that is for the package stage. Elaboration: not available (this lane does not elaborate), and the design has no Lean file.
- Downstream use: positive Hermite interpolation (OAI26AHPI, Theorem 6.4, the statement PositiveHermiteInterpolationPartII is to make; taken from the Summary and the plan's consumers), 8 clauses: 0 < a < B → real scalars; E with the corkscrew condition at T with constant C → 1.3(a); even multiplicity function → Conventions; logarithmically sparse with constant D → 1.2(a); gap δ from zero → 1.2(a), existence 1.2(b); real smooth family bounded in 𝓔_a → 1.1(a); nonnegative family bounded in 𝓔_B and supported in E → 1.1(a) with pointwise conditions; agreement of transform derivatives with real offsets at zero → 1.4(a), (c); the estimate ‖τ_(−T)P‖_(B,j) ≤ C_j e^(a|T|)‖f‖_(a,j+k) → 1.1(a) seminorms and translates.
- **Copyright.** The README's definitions, remarks and routes were set beside the manuscript's Definitions 6.1–6.3, its example and Theorem 6.4, and beside the docstrings of the Lean files (`smoothHull`, `decay_smoothHull`, `clusters`, `ZeroGap`, `bank`): only formulas and standard names coincide. No table, figure or list is taken over.
- Source independence: 10 passages compared with 2 sources, none shared; largest share OAI26AHPIlib, 27 of 36 locators (7 citations naming 20 files, against 9 of OAI26AHPI); contents compared with OAI26AHPI (7 subsections of its Section 6) and with the file list of the OAI26AHPIlib folder: independent.
- Research link: The sections are the vocabulary of positive Hermite interpolation (OpenAI, 2026, Theorem 6.4) and its use for interpolation at the zeros of Artin L-functions (Corollary 6.5); the README's Summary names the leading-term theorem for L-functions of abelian varieties as end goal. Rests on the README and OAI26AHPI §6.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): every headline and central notion is carried by the OpenAI collection (github.com/openai/math, manuscript and Lean files, unrefereed), which meets the tests of published mathematics, personal mathematics and importance. Field: real and complex analysis, mathematics. No cited author matches the pull request's author.
- Filed text: 6 sections compared; departures: none. (Board issue 50371. §§1–5 are carried in 1.1–1.4 and 2.5 with every bullet, constant and status; §6(a)–(c) are carried as citations of 1.1(c) and 1.1(b), as the filed text itself describes them; the definition of §6(d) is in 1.1(a) and its equivalence in 3.6. The two family bullets of §1(d) on translates and conjugates are carried in the general form the filed text gives in the next sentence. The three roadmap citations and the end goal are as filed.)

## Not verifiable

- The claim that the eight named parts of the family use this roadmap, and that LeadingTermsOfLFunctionsOfAbelianVarieties states the end goal: none of these roadmaps is on main, on the board or among the open pull requests, so there is no text to read.
- Elaboration of any statement: not available in this lane.
- The collection's Lean files were read as text, not built; "proved in the collection's Lean development" was checked as the existence of closed declarations with the stated content, not by compilation.
- Ownership against open pull requests was checked by search over their heads, by object; no pull request's files were read in full.

## Source issues

- none

## For the human reviewers

- Licence: both sources are the repository openai/math (Apache-2.0, copyright placeholder not filled in, per the filed text); its README calls the manuscripts unrefereed raw research data. The scope rests on maintainers' decision 1.
- The library past the pin: `TauCeti/Analysis/MellinTransform/` on main has files the pin lacks (among them `MellinDeriv.lean`, `WeightedNorm.lean`, `MomentStrip.lean`). I opened only `MomentStrip.lean`; it states no target of this roadmap. `MellinDeriv.lean` was not opened.
- Nine roadmaps named as end goal or consumers exist nowhere yet (see Questions for the author).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3b32811df2d640646dd011b4eb79c9c7c9575088", "job": "REV-DESIGN-PositiveHermiteInterpolation", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
