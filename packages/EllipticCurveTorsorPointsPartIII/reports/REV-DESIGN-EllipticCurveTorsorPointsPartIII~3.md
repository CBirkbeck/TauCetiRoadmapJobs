<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47505#issuecomment-8114336065 -->
Review (codex) of fcbe0e9

Verdict: needs_changes

**Source independence:** 16 passages compared with 3 sources: the eleven sampled target passages and five further comparison/route passages, with no reproduced source prose found. OAI26lib has the largest share: all 11 target-locator paragraphs (covering 18 formal files); the eight manuscript comparison locators and one Chambert-Loir–Thuillier comparison were counted separately. The formal file arrangement and the manuscript contents were compared: dependencies force the section-space/factorisation/balance chain, eigen-section/trace/small-span chain and pencil/evaluation/discriminant chain. The roadmap groups several files within each mathematical target and does not adopt the manuscript's chapter sequence.

**Research link:** The three headlines provide section-height, spanning and discriminant estimates used in the Tate–Shafarevich programme described by OpenAI (2026), OAI26TSF §2.2 and Lemmas 2.13 and 2.16. The general intersection comparison is Chambert-Loir–Thuillier (2009), Théorème 1.4. These links were checked in the cited texts.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal collection's unrefereed status and research fit. The subject is arithmetic geometry; all three headlines have the named formal declarations. The general intersection comparison is independently supported by Chambert-Loir–Thuillier, Annales de l'Institut Fourier 59 (2009), 977–1014, verified from the publisher.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The plan's two-zero check includes a repeated two-torsion point, which is not a split section.

   An implementer following the check in `packages/EllipticCurveTorsorPointsPartIII/design/plan.json`, line 162, would be asked to prove splitness without distinct zeros. On E: y² = x³ − x, take m = 1, d = 2 and the nonidentity two-torsion point R = (0, 0). Then −R = R, and the proposed function is x_E. Its value at the group identity O is 1, while its zero divisor is 2(R). The proposed family (R, −R) has two indices and only one image, contrary to the injectivity required by the plan's definition at line 140 and by README 2.2(b), line 88. The source agrees: OAI26lib, ShaFiniteness/Section/Split.lean, `SplitS`, lines 53–58, requires injectivity.

   Copy the restrictions already present in the README's two-zero check, line 105, into the plan's check: m = 1, d = 2 and 2R ≠ 0. This excludes the counterexample. As a positive control, on y² = x³ + 1 with R = (0, 1), the two zeros of x_E are (0, 1) and (0, −1), which are distinct, and x_E(O) = 1. The unrestricted factorisation theorem, which permits multiplicities, stays unchanged.

2. **F02** (P2) The plan's strictness check asserts a positive square at the identity, where it is zero.

   The check in `packages/EllipticCurveTorsorPointsPartIII/design/plan.json`, line 416, says that Q = P gives δ(P)² > 0 = δ(2P)δ(0), but it imposes no P ≠ 0. Set P = Q = O at any finite world. Since δ(O) = 0, both sides are 0, and the claimed strict inequality becomes 0 > 0. Thus this is not a counterexample to the identity at that instance. The source's strict hypothesis is explicit in OAI26lib, ShaFiniteness/Section/Perturb.lean, `delta_mid`, lines 26–27.

   Carry over the README's complete check from 2.7, line 244: Q = P ≠ 0 with ρ(P) < 1. Then δ(P) = ρ(P) > 0, whereas δ(2P)δ(O) = 0. For example, at a good prime 5 with ρ(P) = 1/5, the two values are 1/25 and 0. No theorem or README check needs changing.

**Summary.** The previous round's repairs hold, but two checks in the plan still omit exclusions present in the README and consequently assert false inequalities or splitness. Both repairs are confined to those checks; the headline statements and the filed statements need no change. There are two P2 findings, no small corrections and no format notes. The six unavailable supplier designs remain the previously settled sequencing limitation, not a new finding.

## Previous findings and repairs

The immediately preceding review has one finding, called F01 in its body and R01 in its summary. Its other remarks and the repair's changed passages were also checked directly.

| Previous remark | Repaired passage and location | Assessment |
| --- | --- | --- |
| F01: dimension at d = 0 | README line 5: “dimension m²d when d ≥ 1 (the constants when d = 0)” | Repaired. For d = 0 the dimension is 1, not 0; for m = 2, d = 1 it is 4. The other dimension statements retain positivity. |
| C01: equivariance field in the second headline | README line 10: “twist-equivariant over ℚ” | Repaired. This agrees with 2.9(a), the trace construction and the filed statement. |
| C02: unused grid prerequisites | README line 149: “for the Check at a good prime only, EllipticCurveEnvironmentsPartIII §1.1”; line 344: “Avoidance (EllipticCurveEnvironmentsPartIII §1.2(a)), for the n² points of G_n with L = 1” | Repaired. Section 2.4 uses packing in its route and grid separation only in its Check. Section 3.11 now uses avoidance in its route. The supplier contract at line 424 states both clauses. |
| N01: publication year | `packages/EllipticCurveTorsorPointsPartIII/sources.toml`, chambertloirthuillier2009: `year = 2009`, DOI 10.5802/aif.2454, with the 2006 deposit explained separately | Repaired. The publisher records Annales de l'Institut Fourier 59 (2009), no. 3, 977–1014. |

The earlier repairs carried by that review also remain present: the first headline says “a nonzero f” (README line 9); pull-backs have n ≥ 1 (lines 55 and 62); the lattice and nonlattice cases of the lead identity are separated (line 67); the root-probe route uses R_i as the centre (line 234); the planned additions follow §0.35 and §5.20 (lines 446–447); and the intersection route invokes §5.17a, with Chambert-Loir–Thuillier stated as a comparison (line 447). The README's nonzero-point exclusions remain in its Checks. R01 and R02 identify occurrences of that same exclusion pattern missed in the plan.

The earlier finding on the six unavailable family suppliers was marked not actionable because of sequencing. Its factual premise persists; the reason has not been refuted. It is not re-raised. No planned supplier addition is being required to exist as a written unit at the design stage.

## Verified sound

The review covered the README, plan and manifest, the preceding repair, all eleven sampled sections, both planned additions, the filed statements and the available supplier texts. The previous adversarial rows with computed values were used for unchanged passages; repaired passages, the sampled clauses and the plan's checks were compared again. The following table records the substantive instances, including both failures. These are mathematical checks, not Lean execution.

| Statement | Instances tried | Computed values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| 2.1(a), Summary: dimension | d = 0; (m,d) = (1,1), (1,2), (2,1) | Constants have dimension 1, while m²·0 = 0; the positive-degree dimensions are respectively 1 = 1, 2 = 2, 4 = 4 | Repaired Summary agrees | None |
| 2.1(a),(c): lowering and canonical value | Constant section at degree 0; lattice lift (1,0) | lower(raise c) = c; fee(c) = abs(c); abs(lead(1,0)) = abs(−1) = 1 = green(O) exp(N(O)) | Holds; replacing green(O) by δ(O) would give 0 | None |
| 2.1(d): value at infinity | d = 0,1,2,3 | The prescribed values are c₀, 0, c₂ and −c₃; L(O) has dimension 1, L(2O) dimension 2 and L(3O) dimension 3 | Sign and exceptional degree agree with the monomial basis | None |
| 2.1(b),(c): pull-back, products, sums | Pull σ_E back by 2; degree-zero product; empty sum | Four zeros and degree 2²·1 = 4; fee(cf) = abs(c) fee(f); empty sum has fee 0, bounded by loss(0)r for r ≥ 0 | Holds with n ≥ 1 | None |
| 2.2(a)–(c): factorisation and Abel condition | d = 0, c ≠ 0; m = d = 1, R ≠ O | Empty product is 1, giving fee(c) = abs(c); every nonzero multiple of σ_E vanishes at O, not at R | Holds, including the empty divisor | None |
| 2.2 two-zero check in the plan | E: y² = x³ − x, R = (0,0), m = 1,d = 2 | −R = R; family size 2, image size 1; x_E(O) = 1 and divisor 2(R) | False splitness assertion | R01 |
| 2.2 corrected two-zero check | E: y² = x³ + 1, R = (0,1) | −R = (0,−1), two distinct zeros; x_E(O) = 1 | Splitness holds | Add 2R ≠ O in the plan |
| 2.3(a)–(c): elementary sections | O; d = 0; good-prime point with abs(x) = p² | fee(σ_E)(O) = 0 = δ(O); fee(x_E)(O) = 1; fee(1) = 1; fee(x_E)(P) = p²·p⁻² = 1 | Holds, including the patched value at O | None |
| 2.3(d): pair | A = O | pair(f,g)(P) = f(P)g(P), green(A)^(2d) = 1; both canonical-value expressions are fee(f)(P) fee(g)(P) | Normalisation agrees | None |
| 2.4(a),(b): balance and distribution | k = 1; k = 2 at a good odd prime with ρ(P) = 1/p | k = 1 gives D = 0; for k = 2 the four factors are 1/p,1,1,1, so product = 1/p = δ(2P) | Holds | None |
| 2.4(c),(d): total height | Empty zero family; amplification k → ∞ | For a nonzero constant, 0 = asum log abs(c) ≤ asum B; error after division is n·asum L/k² → 0, leaving Σ height(R_i) ≤ asum B | No residual error; zero section excluded | None |
| 2.5(a)–(d): eigen-sections and pairing | m = 1; m = 2; n = 3, t = (1/3,0), s = (0,1/3) | eig₀ = σ_E; four independent sections span dimension 4; χ₃(t,s) = exp(−2πi/3), whose inverse is exp(2πi/3) | Basis count and pairing direction agree with the supplier's phase convention | None |
| 2.5(e),(f): canonical values and monomials | m = 1,t = O; d = 0 | fee(eig₀)(P) = δ(P)/green(O) = δ(P); monomial 1 has fee 1 = s⁰ and exp(C·0) = 1 | No zero denominator; exponent agrees | None |
| 2.6: pencil and products | n = 2,d = 2; n = 3,d = 2; evaluation at Q,−Q | For n = d = 2 products span 1,x,x², dimension 3 < 4; for n = 3 the target dimension is 5; x(Q) = x(−Q) prevents separating this pair at degree 2 | Strict d < n and the evaluation counts exclude the failures | None |
| 2.7(a): strictness check in the plan | P = Q = O | δ(P)² = 0; δ(2P)δ(O) = 0; claimed 0 > 0 fails | False check | R02 |
| 2.7(a) corrected check and good-prime units | Q = P ≠ O, ρ(P) = 1/5; ρ(Q) < 1 = ρ(P) | First pair: 1/25 versus 0. Second pair: δ(P+Q)δ(P−Q) = 1 with both factors ≤ 1, hence both are 1 | README checks hold | Carry exclusion into plan |
| 2.7(b),(c): nearby roots | r ≤ 0; r > 0 and n = m²d disjoint balls | For r < 0 no probe has nonnegative distance ≤ r; for r = 0 the probe equals its centre and strict fee comparison fails. With probes and separated centres, n balls supply n distinct roots, exhausting the zero count n | Hypotheses exclude degenerate probes; uniqueness follows | None |
| 2.8: twists, conjugation and traces | Trivial twist; cocycle in G₂; K = ℚ | twist_g(P) = gP; 2·coc(g) = O gives 2·twist_g(P) = g(2P); trace over degree 1 is f; trace with coefficient 0 is 0 | Requires a spanning coefficient set, not just {0}; transported world is essential | None |
| 2.9: small spanning sections | m = 1,K = ℚ; degree n trace bound | Threshold is 100+C at the supplied normalisation of adelicCost ℚ; n·exp(cost+1)·a_E²·m²·max(2,C_geo)² = exp(log n+cost+C+2 log m) | Exact constant and ℚ-equivariance agree | None |
| 2.10: relative span and discriminant | X = O, φ = id, m = 1,d = 3; orbit size 2 at m²d = 2 | First: orbit size 1, F = K, height(O) = 0, bound 2(2H+cost K+1+log[K:ℚ]); second: 2+3 = 5 > 4, so the product-evaluation condition fails | Covers the first case and excludes the small-degree failure | None |
| 2.10: arithmetic sum | B = winf H − d log green(mφX) | asum B = H + m²d·height(φX); asum(2B) = 2H + 2m²d·height(φX) | Matches the coefficient 2 outside the discriminant bound | None |
| 3.11(a),(b): realisation and scaling | P = O; abs(x) = p², abs(y) = p³; exponent n = 0 | green(O) = abs(1) = 1; abs(x/y) = 1/p = ρ(P); f = −n log green gives exp(−f) = greenⁿ and asum f = n·height(P), both 1 and 0 respectively at n = 0 | No division by zero; bad places retained in S | None |
| 3.11(c): grid proximity | n = 0,1 | n = 0: choose τ = P ∈ G₀, distance 0; n = 1: τ = O and distance ρ(P) = ρ(1P) | Both boundary cases hold | None |
| 3.11(d), repaired avoidance route | n = 1, empty family; n = 2 at p = 5, three nonzero grid points; all four grid points | Empty family: 0 < 1, Q = O. Three points: 3 < 4 and all ρ(O−P_i) = 1. Four points: every Q meets itself at distance 0 | Strict cardinality is sharp; L = s = 1 gives the claimed value | None |
| 3.11(d),(e): nonzero n and isometries | n = 0; identity pad isometry | abs(0) = 0 ≠ 1 excludes n = 0 from (d); under identity, green(O) = 1 on both sides and ρ(O) = 0 on both sides | Holds | None |
| Planned Layer 0 addition | Translation by A; torsion test point Q off the zeros; k = 1 | Pull-back of (O) has support −A; Σ ĥ(Q−R_i) = Σ ĥ(R_i), while ĥ(Q) = 0; k = 1 gives d_v = 0 | Direction and global constants agree | None |
| Planned Layer 5 addition | ℙ¹, s = x₀−x₁ and 2x₀−x₁; model coefficients a_C possibly negative | 0 ≤ log 2 and log 2 ≤ log 3. With e = min a_C/m_C, Σ a_C deg(C) ≥ e·deg(X), even for e < 0; replacing M,s by powers scales both sides by r^(d+1) | Normalisation and vertical-fibre sign agree | None |
| Planned Layer 5 elliptic specialisation | M = O(N·O), N ≥ 1 | Left side N·Σ ĥ(R_i), self-intersection 0, degree N; cancelling N gives Σ ĥ(R_i) ≤ Σ n_v b_v | Recovers the stated general height bound | None |

### Source verification

All eleven seeded targets were read against OAI26lib at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. The file locators below are within `lean/OAI/NumberTheory/`; no theorem number or printed page is applicable to a Lean declaration. These are the actual declarations checked, including their hypotheses, rather than inferences from the filenames.

| README target | Source locators opened | Comparison |
| --- | --- | --- |
| 2.1 | ShaFiniteness/Section/Basic.lean: raiseS, lowerS, sectsEquiv, finrank_Sects, Sects.pull, feeS and its laws | Positive m²d for finrank; pull-back and multiplicative exponents; finite-sum loss. The n ≥ 1 restriction respects the roadmap's level convention. |
| 2.2 | Section/Split.lean: Sects.factor, SplitS, SplitS.factor, unique, proportional, exists_of_sum, exists_split, exists_normalized | Arbitrary factorisation counts multiplicity; SplitS requires injectivity. This distinction is exactly R01. |
| 2.3 | Section/Operations.lean: sigmaS, xS, feeS_xS, feeS_xS_unit, exists_xS_even, pairS, feeS_pairS, covariant_pairS | Patched values, finite-world condition, even-degree restriction, and A defined over K all match. |
| 2.4 | Section/Balance.lean: algebraic_zero, SplitS.balance, split_sigmaS, delta_distribution; Section/Height.lean: SplitS.sum_height_le, sum_height_le_arch | Split nonzero section, covariance, field-finite majorant and exact no-error conclusion match. The amplification proof in Height.lean, lines 35–71, was read. |
| 2.5 | Section/Eigen.lean: eigS_add, map_eigS, eigS_independent, span_eigS, feeS_eigS, green_grid_bound, feeS_eigS_bound; Section/Monomials.lean: expansion, conj, span_monS, cheap_span_Sects | Nonzero m, character direction, m² independent sections, exponent 2m²d and the explicit cheap-span constant agree. |
| 2.6 | Section/Pencil.lean: avoid, avoid_two, pencil_pair, pencil, pencil_span, free_of_span; Section/Eval.lean: eval_pairs_span | Counts #s+2, #s+4 ≤ 2m²d and #ι+3 ≤ 2m²d, and strict d < n, agree. |
| 2.7 | Section/Perturb.lean: delta_mid, delta_add_lt, delta_add_le, ne_of_probe, root_near, split_near | Strict radius comparison, probe direction, nonzero section, nonempty index type and separated centres agree. The unrelated probe_of_approx is expressly not imported. |
| 2.8 | Section/Twist.lean: nsmul_twist, conj_twist, covariant_untwist, Covariant.untwist, feeS_conj_twist, Covariant.fee_twist; Section/Descent.lean: traceFn, Covariant.trace, Covariant.of_trace_mem | The world changes with the automorphism; trace descent uses a spanning subset of K and the multiplicative action. General trace ownership is cited. |
| 2.9 | Section/Small.lean: SmallS, SmallSpan, mem_span_smallS_of_trace, smallSpan_of_split_field | ℚ-equivariance, finite/archimedean bounds, splitting-field hypotheses and log-degree + cost + C + 2 log m threshold agree; lines 48–108 checked. |
| 2.10 | Section/Relative.lean: orbit_span; Section/Discriminant.lean: orbit_discr_eval, section_discr; ShaAV/Seed/Ram/Orbit.lean: orbit_span | Injectivity of φ, algebraicity of φX, orbit bound, 3 ≤ m²d and the factor 2 in the bound agree. General orbit span is cited at its owner. |
| 3.11 | ShaFiniteness/Green/Scale.lean: green_realize, green_scale; Pad/Grid.lean: near_grid, grid_far; Pad/Iso.lean: PadIso and its transport laws | Good-prime realisation, the exceptional-place set in global scaling, n = 0 proximity, prime-to-p avoidance and pad transport agree. |

For the repaired route of 3.11(d), RankCircuits/EC/Sampling.lean, avoidance at lines 24–34, was also read: the inequality 1 ≤ δ·s²·L becomes 1 ≤ ρ when s = L = 1. For 2.3 the stronger finite-world estimate used by the Check is present in the filed supplier's §14(c).

OAI26TSF was checked at §2.2 and Definition 2.7, printed p. 20; Definitions 2.9–2.10 and the following bound, p. 22; Lemma 2.13, p. 28; and Lemma 2.16, p. 34. In particular, extraction lines 1047–1078, 1381–1388 and 1658–1667 support the manuscript comparisons. They do not replace the formal collection's more specific statements. Chambert-Loir–Thuillier, Théorème 1.4, printed p. 5 of the cited preprint (extraction lines 220–229), gives the divisor/intersection equality used for the comparison in the planned Layer 5 addition. The publisher's [article record](https://aif.centre-mersenne.org/item/?id=AIF_2009__59_3_977_0) verifies the corrected publication year, volume and pages. The manifest has one entry for that work, including both DOI and arXiv identifiers.

No additional unread source was identified. No source entry was added or changed during this review.

### Pinned libraries and ownership

The library declarations were opened at the specified pins, Mathlib 9a422c5b and Tau Ceti f98bd9c3:

| Declaration or object | File and line at the pin | What it supplies and its limits |
| --- | --- | --- |
| Module.Dual.exists_forall_mem_ne_zero_of_forall_exists | Mathlib/Algebra/Module/Submodule/Union.lean, line 106; finite index and infinite field context at line 88 | Simultaneous avoidance by a linear functional; not the specialised section estimates. |
| WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff | TauCeti/AlgebraicGeometry/EllipticCurve/Affine/FunctionField/Genus.lean, line 151; ellipticity at line 145 | The p+q·y description, with 2·p.natDegree ≤ n and q = 0 or 2·q.natDegree+3 ≤ n. |
| WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity | Same file, line 220 | Dimension n for positive n. It does not identify the roadmap's patched functions with rational functions; 2.1(d) is that bridge. |
| TauCeti.Isogeny.divisorPullback_mulByIntIsogeny_ofPoint | TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/MulByInt/DivisorPullback.lean, line 143; separable-closure context at line 137 | Multiplication pull-back as a fibre sum, assuming the integer is nonzero in the field. Characteristic zero and k ≥ 1 satisfy this here. |
| thetaSections | TauCeti/Analysis/Complex/Theta/Sections.lean, line 55 | Entire functions on ℂ with theta quasiperiods. This is not the patched T²-function carrier, an adelic canonical value or SmallSpan. |

Object searches in both pinned libraries, main, the board packages and the indexed open heads found no second owner of the new Sects/fee/SmallSpan statements or the planned general sup-norm bound. Existing Riemann–Roch and divisor-pullback results are cited. Sections 2.8(c)–(d), 2.10(a) and the general pad-isometry construction retain their named owners instead of replanning those constructions. No second copy of this roadmap on main, dropped cited id or conflicting revision was found in the overlap material and the texts checked.

The three closest-roadmap lists were examined. The relevant open scopes were read at their supplied heads: EllipticCurveEnvironments (pull request 9292), PressureLawsAndTaggedPacketsPartIII (8415), PressureLawsAndTaggedPacketsPartVII (8434), and ActivationOfProjectedProducts (9034). TateShafarevichFiniteness was read on main. The pressure roadmaps' arenas, Witt prisms and staged algebra, and Activation's chart prices, are different objects despite shared vocabulary. The closest-by-results list was empty.

Overlap check: read EllipticCurveEnvironments, TateShafarevichFiniteness, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartVII, ActivationOfProjectedProducts; shared theta-section foundations belong to EllipticCurveEnvironments and are cited here; Tate–Shafarevich exponent/period reductions belong to TateShafarevichFiniteness; the other three share no construction owned here.

### Supplier order and planned additions

Every Needs line and supplier contract was read. The available EllipticCurveEnvironments head has §§1.1, 1.3, 2.5, 2.6, 2.7, 3.10 and 4.11 with the torus/grid, phase, lead, section calculus, factorisation, coordinate model and metric laws used here. In its README these begin at approximately lines 43, 86, 146, 177, 199, 291 and 327 respectively; its source supplies lead = ε on the lattice and N(O) = 0, not an identity obtained by substituting δ(O) for green(O).

On main, HeightsRationalPointsAndObstructions §§0.23–0.24 (lines 440 and 452), §1.18 (line 910), §§5.17a–5.17b (lines 2758–2807) and §5.17g (line 2883) provide the stated canonical-metric, local-height, intersection-recursion, adelic-limit and canonical-height comparisons. EllipticFunctionsLiouvilleTheory §3.2 (line 435) supplies the Abel comparison; CanonicalModelsAndGonality §3.7 (line 730) is the cited canonical-ring comparison; EllipticCurves §4.2 (line 1117) gives the formal-group/reduction comparison. These comparisons are not substitutes for the unavailable family supplier designs listed below.

Both `gaps` entries plan additions to HeightsRationalPointsAndObstructions, which is on main. The named layers exist and end at §§0.35 and 5.20. The first addition is the translation/distribution statement for Néron functions, not merely this model's δ formula. The second is stated for integral projective varieties and ample semipositively metrised bundles, not just elliptic curves. The existing local-height laws and intersection recursion are cited as inputs; the new statements are not already stated there. The README expressly describes both as additions and says no route uses them. Their unwritten units therefore create no design-stage gap. No supplier is `none`, and no undeclared gap token was found.

The dependency command returned:

```
candidate: EllipticCurveTorsorPointsPartIII is not in the merge order yet; checked as if placed after EllipticCurveEnvironments (the intake inserts it when its design is accepted)
depcheck: 166 roadmaps, 939 edges, 0 problem(s)
```

There was no UPWARD or CYCLE line. The section command ended with:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 65 finding(s) against bfcbf9b069aa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 65 diagnostic rows were `UNRESOLVED`, with reason “no roadmap has that name”; none was CYCLE, HELD, NO-NEEDS or UNSECTIONED. Here is the complete distribution by cited roadmap, preserving the command's result without repeating identical diagnostics:

| Cited roadmap | UNRESOLVED rows |
| --- | ---: |
| EllipticCurveEnvironmentsPartII | 19 |
| EllipticCurveTorsorPoints | 16 |
| LocalDifferentsThroughEmbeddings | 12 |
| LocalDifferentsThroughEmbeddingsPartIII | 10 |
| EllipticCurveEnvironmentsPartIII | 7 |
| SmallSectionsOnAmbientAbelianVarietiesPartIII | 1 |

These are the earlier settled sequencing issue, not false positives and not new findings. The proposed additions to HeightsRationalPointsAndObstructions are not among them.

### Headline and downstream-use checks

The README's three headlines are the error-free total height bound, the small spanning theorem over a splitting field and the root-discriminant bound from sections. All three appear with their substantive hypotheses in §§2.4, 2.9 and 2.10 and in the plan. This is a design: there is no Suggested.lean to elaborate or probe for padding. Elaboration: not available (this lane does not elaborate). No Lean signature, import or one-tactic-probe result is claimed. The package stage must assess these headlines against the pins rather than substitute elementary consequences. No sorry'd data or set_option occurs in the reviewed design.

The provider names below identify the complete intended interfaces. References to the six unavailable family designs have only the filed-text support described under Not verifiable; these lines do not certify their current section headings.

Downstream use: total height of zeros, 6 clauses: nonzero split section with m²d distinct zeros → 2.2(b); fee at every world → 2.1(c); covariance over the algebraic numbers → LocalDifferentsThroughEmbeddingsPartIII §1.5(a); field-finite B and asum → LocalDifferentsThroughEmbeddings §§4.11–4.12; height → EllipticCurveTorsorPoints §2.4; exact inequality with no error → 2.4(c), distribution and amplification in its route.

Downstream use: small spanning sections, 7 clauses: m ≥ 1 and twist killed by m → EllipticCurveTorsorPoints §3.6; zero defined over K and all m-torsion over K → the same section and §2.2; ℚ-equivariance and the two local bounds → 2.9(a); finite trace descent → 2.8 and LocalDifferentsThroughEmbeddingsPartIII §1.5(e); cost → LocalDifferentsThroughEmbeddings §3.8 and its named class instance; explicit C → 2.9(b); threshold and spanning conclusion → 2.9(c).

Downstream use: root discriminants from sections, 8 clauses: algebraic X, finite orbit and field F → EllipticCurveTorsorPoints §§2.2, 3.6–3.7; injective φ and algebraic φX → explicit hypotheses of 2.10(b); orbit size at most m²d and 3 ≤ m²d → 2.10(b), used in 2.6(d); S spans → 2.10(b); covariance of its evaluated functions → 2.10(b) and 2.8; relative span → SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8, cited in 2.10(a); fee-to-height conversion → 2.1(c), 2.4 and EllipticCurveTorsorPoints §2.4; discriminant bound with its explicit constant → 2.10(b) and the same supplier's §3.8(b).

The all-world statements retain the slack and bad-place terms. A good-prime hypothesis is used only where the statement and source impose it, notably the local realisation and grid clauses. No computational algorithm or route-specific weakening replaces the general claims.

### Fidelity to the filed text

The comparison is with board issue 42645, not with the manuscript in place of the filing.

| Filed section in board issue 42645 | Design location | Outcome |
| --- | --- | --- |
| Scope | Summary; Scope and ownership | Reworded; same elliptic-model scope and end goal |
| Statuses | Conventions; status lines of each target | Same T1 status; named class instance retained |
| Notation | Conventions | Reworded; same meanings and normalisations |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | Cited at the named owners |
| §1 | 2.1(a)–(c) | Reworded; positive-degree dimension retained; pull-back range made explicit |
| §2 | 2.2 | Reworded; multiplicities distinguished from splitness |
| §3 | 2.3 | Reworded |
| §4 | 2.4; planned additions after HRPO §§0.35 and 5.20 | Reworded; both general additions retained |
| §5 | 2.5 | Reworded; explicit constants retained |
| §6 | 2.6 | Reworded; counts and strict pencil inequality retained |
| §7 | 2.7 | Reworded; centre/probe direction retained |
| §8 | 2.8 | Reworded; (c)–(d) cited at LocalDifferentsThroughEmbeddingsPartIII §1.5 |
| §9 | 2.9 | Reworded; ℚ-equivariance, class and named instance retained |
| §10 | 2.10 | Reworded; (a) cited at SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8 |
| §11 | 3.11 | Reworded; (e) cites the pad-isometry owner; avoidance restored in the route |
| §12 | Relation to the manuscript | Reworded; manuscript and formal-library statements distinguished |
| Why it matters | Opening Summary; downstream consumers | Reworded; finiteness goal and Parts IV–V chain retained |
| Sources | References and manifest | Same works, publication metadata corrected |

The renumbered supplier citation for the place-data class follows LocalDifferentsThroughEmbeddings §3.8(g), as carried by the earlier repair; its current heading cannot independently be checked here. No filed status was weakened to a conditional statement. R01 and R02 concern added checks and do not alter filed mathematics.

Filed text: 18 sections compared; departures: none.

Source independence: 16 passages compared with 3 sources: the eleven sampled target passages and five further comparison/route passages, with no reproduced source prose found. OAI26lib has the largest share: all 11 target-locator paragraphs (covering 18 formal files); the eight manuscript comparison locators and one Chambert-Loir–Thuillier comparison were counted separately. The formal file arrangement and the manuscript contents were compared: dependencies force the section-space/factorisation/balance chain, eigen-section/trace/small-span chain and pencil/evaluation/discriminant chain. The roadmap groups several files within each mathematical target and does not adopt the manuscript's chapter sequence.

Research link: The three headlines provide section-height, spanning and discriminant estimates used in the Tate–Shafarevich programme described by OpenAI (2026), OAI26TSF §2.2 and Lemmas 2.13 and 2.16. The general intersection comparison is Chambert-Loir–Thuillier (2009), Théorème 1.4. These links were checked in the cited texts.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal collection's unrefereed status and research fit. The subject is arithmetic geometry; all three headlines have the named formal declarations. The general intersection comparison is independently supported by Chambert-Loir–Thuillier, Annales de l'Institut Fourier 59 (2009), 977–1014, verified from the publisher.

## Beyond the filed text

Section 2.1(d) adds the bridge to the pinned Riemann–Roch spaces; the Checks and convention witnesses are additional; the closing manuscript comparison has additional explanatory items; and the planned Layer 5 statement adds the Chambert-Loir–Thuillier comparison. These additions were reviewed as statements. The explicit constants in §§2.5 and 2.9 are already filed. The revised avoidance contract describes the supplier clause used by the filed route.

## Not verifiable

- Five family packages have filed text and triage but no accessible design: EllipticCurveEnvironmentsPartII, EllipticCurveEnvironmentsPartIII, EllipticCurveTorsorPoints, LocalDifferentsThroughEmbeddings and SmallSectionsOnAmbientAbelianVarietiesPartIII. Their filed mathematical clauses were read, but the cited design ids cannot be certified against current headings. The board-package index was read before drawing this conclusion.
- LocalDifferentsThroughEmbeddingsPartIII has no available package folder. Its intended interfaces are recorded in the supplied filed material, including the scaling and trace statements; its current design could not be opened.
- LocalDifferentsThroughEmbeddings §3.8(g), the named instance proving the place-data class, cannot be independently checked in the available supplier design. Its filed status is retained; no weakening is requested.
- The exact identification with a canonical Néron metric in README line 71 depends on the cited Remark of EllipticCurveTorsorPoints §2.3. That design is unavailable; the accessible filed discussion is not a substitute for checking that Remark's precise normalisation.
- No Lean elaboration, binder-retention check or padding probe was run: this lane does not elaborate and this design has no Suggested.lean.
- Open-work ownership was checked by object searches and by reading the listed closest scopes, not by reading every open roadmap in full.

Automatic checks set aside as false positives: none. The 65 unresolved supplier citations are real availability limitations covered by the previously settled sequencing finding.

## Source issues

- none

## For the human reviewers

- Sequencing: the section check still cannot resolve 65 citations to six family supplier designs. Their earlier finding remains settled as not actionable here; the intake must account for their availability.
- Licence: OAI26lib and OAI26TSF are recorded as Apache-2.0; the formal source files inspected lack individual copyright headers. This design restates mathematics in prose and contains no Lean file copied from that development.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "fcbe0e95152d43e531bb870b3f73ef7225a68c05", "job": "REV-DESIGN-EllipticCurveTorsorPointsPartIII~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
