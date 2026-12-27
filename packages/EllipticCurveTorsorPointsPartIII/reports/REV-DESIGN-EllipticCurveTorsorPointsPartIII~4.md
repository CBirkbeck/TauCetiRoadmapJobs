<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47505#issuecomment-8116973681 -->
Review (codex) of 6ffc722

Verdict: needs_changes

**Source independence:** 16 passages compared with 3 sources, with no copied expressive prose found. These are the eleven sampled sections, the four manuscript-comparison paragraphs and the planned divisor-height comparison. OAI26lib has the largest share: 14 of 21 explicit source-name occurrences before References (6 OAI26TSF and 1 Chambert-Loir–Thuillier). Its file arrangement and the manuscript contents, printed p. 15, were compared: no chapter-for-layer mapping. Sections 2.1→2.2→2.4, 2.5→2.8→2.9, 2.6→2.10 and 2.4→3.11 have explicit mathematical dependencies; the design groups eighteen formal files into eleven mathematical sections.

**Research link:** The section-height, spanning and discriminant estimates feed the Tate–Shafarevich programme of OpenAI (2026), OAI26TSF §2.2 and Lemmas 2.13 and 2.16, as the README states. The general intersection comparison is Chambert-Loir–Thuillier (2009), Théorème 1.4. These source passages were read.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal collection's unrefereed status and research fit here. All three headlines occur in the named formal declarations; the field is arithmetic geometry. The added general intersection comparison is supported by Chambert-Loir–Thuillier, Annales de l'Institut Fourier 59 (2009), 977–1014. The pinned theta and elliptic Riemann–Roch APIs supply concrete lower interfaces.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The plan's scalar law for split sections needs a nonzero scalar.

   An implementer following target 2.2's statement would be asked to preserve splitness under multiplication by zero. In `packages/EllipticCurveTorsorPointsPartIII/design/plan.json`, line 119, clause (b) says “cf split”; neither it nor the hypotheses at lines 120–123 restricts c. Take m = 1, d = 0, f = 1 and the empty family R. This is a split section: its degree and number of zeros are both 0 and f is nonzero. For c = 0, however, cf = 0, contradicting the nonzero condition in the plan's own definition at line 140. The source has precisely the missing assumption: OAI26lib, ShaFiniteness/Section/Split.lean, SplitS.smul, lines 80–86, takes a scalar a with a ≠ 0; SplitS.ne is at line 55.

   Change “cf split” to “cf split for c ≠ 0”, as `packages/EllipticCurveTorsorPointsPartIII/design/README.md`, §2.2(b), line 88, already says. This also restores the restriction in the filed §2(b) of board issue 42645. On the same instance, c = 2 gives the nonzero constant 2 with no zeros, whereas c = 0 is excluded. No README theorem or source entry needs changing.

**Summary.** Both previous findings are repaired, and the four further checks changed by the repair have the required exclusions. One missing hypothesis remains in the plan's statement of the scalar law for split sections; the README and filed statement already have it. There is one P2 finding, no small corrections and no format notes. The previously settled availability limitation for six family suppliers remains recorded below.

## Previous findings and repairs

The previous report calls its two findings F01 and F02 in the finding text, and R01 and R02 in its table. Both are repaired. The quotations below are from the revised plan; their line numbers refer to `packages/EllipticCurveTorsorPointsPartIII/design/plan.json`.

| Previous finding | Repaired passage | Assessment |
| --- | --- | --- |
| F01: repeated two-torsion zero | Line 162: “m = 1, d = 2, 2R ≠ 0: x_E − x(R)σ_E² is split with zeros (R, −R)” | Repaired. The two points are distinct exactly when 2R ≠ 0. |
| F02: strictness at the identity | Line 416: “Q = P ≠ 0, ρ(P) < 1: δ(P)² > 0 = δ(2P)δ(0)” | Repaired. The positive square is now justified. |

The repair also changed four related checks. At line 281 the two-zero height check now requires “c ∈ ℚ with c³ + ac + b ≠ 0, R ≠ 0 with x(R) = c”; at line 383 the avoidance check requires “2Q ≠ 0”; at line 507 the eigen-section cost check specifies “m = 3, t ≠ 0, archimedean world”; at line 545 the point-over-K check specifies “φ = id, m = 1, d = 3”. All four agree with their README Checks. Their computations appear below.

The search for the same omitted-exclusion pattern included the other plan tests and the statements and API summaries, not just the six edited tests. R01 records the remaining scalar-law occurrence. The earlier repairs are still present: positive-degree dimension, nonzero section in the height headline, positive pull-back index, the separate lattice case for lead, the centre/probe direction, rational twist-equivariance, and the placement and routes of the two planned additions.

The earlier finding about unavailable family designs was settled as not actionable because of sequencing. The present files and available heads do not refute that reason. It is not re-raised, and planned additions are not being required to exist as written units at the design stage.

## Verified sound

The review read the README, plan and source manifest, all six changed checks, all eleven seeded sections, both planned supplier additions and the filed text. For unchanged material, the previous adversarial rows were used only where they contained computed values; the sample and repaired passages were checked again. The table records the computations relevant to the sample, the headlines, the changed checks and R01. These are mathematical computations, not Lean executions.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| 2.1(a), dimension and lowering | d = 0; (m,d) = (1,1), (1,2), (2,1) | Constants have dimension 1, whereas m²·0 = 0; positive-degree dimensions are 1 = 1, 2 = 2, 4 = 4; lower(raise f)(P) = f(P)·lead(mP̃)^d/lead(mP̃)^d = f(P) | Dimension restriction and nonzero denominator hold | None |
| 2.1(b),(c), products and pull-back | σ_E pulled back by 2; constant 2 at degree 0; empty sum | Four zeros, degree 2²·1 = 4; fee(2f) = abs(2)·fee(f); empty sum has fee 0 ≤ loss(0)r for r ≥ 0 | Exponents and empty case agree | None |
| 2.1(c),(d), patched origin | d = 0,1,2,3; lattice lift (1,0) | Origin values c₀, 0, c₂, −c₃; abs(lead(1,0)) = 1 = green(0)exp(N(0)); unpatched x has value 0 rather than required 1 | Sign and patch distinguish the intended carrier | None |
| 2.2(a),(c), factorisation and Abel condition | Nonzero constant; m = d = 1 | Empty product = 1, factor constant = abs(f); σ_E has its one zero at 0, so prescribed R ≠ 0 with sum R cannot occur | Empty divisor and sum condition agree | None |
| 2.2(b), scalar law in plan | m = 1,d = 0,f = 1,R empty,c = 0 or 2 | f has 0 zeros and f ≠ 0; 0f = 0 fails nonzeroness; 2f = 2 has 0 zeros and is nonzero | Plan omits the needed exclusion | R01 |
| Repaired 2.2 two-zero check | y² = x³ − x, R = (0,0); y² = x³ + 1, R = (0,1) | First: −R = R, divisor 2(R), one distinct zero, 2R = 0. Second: −R = (0,−1), two distinct zeros, 2R = (0,−1) ≠ 0; x_E(0) = 1 in both | First instance excluded; second satisfies splitness | Repaired |
| 2.3(a)–(c), elementary sections | P = 0; d = 0; p = 5, abs(x(P)) = 25 | fee(σ_E)(0) = 0 = δ(0); fee(x_E)(0) = 1; fee(1) = 1; ρ(P) = 1/5 and fee(x_E)(P) = 25/25 = 1 | Patched and finite-world values agree | None |
| 2.3(d), pair | A = 0 | c(P,0) = 1, green(0)^(2d) = 1; both sides are fee(f)(P)fee(g)(P) | Normalisation agrees | None |
| 2.4(a),(b), balance and distribution | Constant f = 2; k = 1; k = 2 at p = 5 with ρ(P) = 1/5 | For f = 2, archimedean log 2 cancels −log 2 at p = 2, giving sum 0. For k = 1, D = 0. For k = 2, product = (1/5)·1·1·1 = 1/5 = δ(2P) | Product formula and distribution sign agree | None |
| 2.4(c),(d), height headline | Empty zeros; amplification by k | Empty height sum = 0; after division the error is (m²d)asum(L)/k², tending to 0; asum(winf H) = H | No residual error; zero section excluded | None |
| Repaired 2.4 two-zero height check | a = 0,b = 1,c = 0; c = −1 | c = 0 gives y² = 1 and two zeros (0,±1), both torsion, so total height 0 and ht(c) = 0. c = −1 gives y = 0 and 2R = 0 | The repeated-root case is excluded; 0 ≤ log 2 + 2(1+N)log max(2,C_geo) | Repaired |
| 2.5(a)–(d), eigen-sections | m = 1,2; t = (1/3,0), s = (0,1/3) at m = 3 | eig₀ = σ_E at level 1; four eigen-sections span dimension 4 at level 2; χ₃(t,s) = exp(−2πi/3), not its inverse | Count and character direction agree with supplier §1.3(c) | None |
| 2.5(e),(f), monomials | d = 0; m = 1,t = 0 | monomial 1 has fee 1 = s⁰ = exp(C·0); fee(eig₀) = δ(P)/green(0) = δ(P) | Denominator and zero exponent agree | None |
| Repaired 2.6 avoidance check; pencil | d = 2,m = 1,s = {Q},P = −Q,2Q ≠ 0; n = 2,3 | P ≠ Q; #s+2 = 3 > 2; f(Q) = f(−Q). At n = d = 2, products span 1,x,x², dimension 3 < 4; at n = 3 they span 1,x,x²,y,xy, dimension 5 | Exclusion and strict pencil inequality are necessary | Repaired |
| 2.6(d), evaluation counts | Empty index set; N = m²d = 3, #ι = 3; N = 2,#ι = 2 | Empty function space has dimension 0; 3+3 = 6 = 2N; small case gives 2+3 = 5 > 4 | Boundary and threshold agree | None |
| Repaired 2.7 strictness check | P = Q = 0; P = Q ≠ 0,ρ(P) = 1/5 | At 0, both sides 0, so no strict inequality. For the allowed point, δ(P)² = 1/25 > 0 = δ(2P)δ(0) | Identity point excluded; negative control works | Repaired |
| 2.7(a)–(c), units and probes | ρ(Q) < 1 = ρ(P) at good prime; r ≤ 0 | δ(P+Q)δ(P−Q) = 1 with each factor ≤ 1, hence each = 1. For r < 0 no nonnegative distance is ≤ r; for r = 0 probe = centre and strict fee comparison becomes a < a | Degenerate probes excluded by existing hypotheses | None |
| 2.7(c), separated roots | Positive r, n = m²d centres, pairwise distance ≥ r | Each probe gives a root at distance < r; two such roots at one point would force two centres at distance < r. Thus n distinct roots exhaust the n-zero bound | Splitness and uniqueness follow | None |
| 2.8, twist and traces | Trivial cocycle; coc(g) ∈ G₂; K = ℚ | twist_g(P) = gP; 2coc(g) = 0 gives 2twist_g(P) = g(2P); degree-one trace with coefficient 1 is f, with coefficient 0 is 0 | Transported world and spanning coefficient set retained | None |
| 2.9, small spanning headline | K = ℚ,m = 1; degree n trace | cost(ℚ) = 100 and threshold = 100+C; n exp(cost+1) a_E²m²M² = exp(log n+cost+C+2log m), M = max(2,C_geo) | Constant and quantifier order agree | None |
| Repaired 2.9 eigen cost | m = 3,t ≠ 0,archimedean world | loss(9) = 9; bound 9s² ≤ 9a_E²M² = exp(C−1+2log 3) | Archimedean factor is now explicit | Repaired |
| Repaired 2.10 point-over-K check | Trivial twist,X = 0,φ = id,m = 1,d = 3 | #O = 1 ≤ 3, 3 ≤ 3; nonzero evaluation in K gives 0 ≤ H by product formula; height(0) = 0, F = K | Bound reduces to rdLog K ≤ 2(2H+cost K+1+log[K:ℚ]) | Repaired |
| 2.10(b), discriminant headline | B = winf H − d log green(mφX) | asum B = H + m²d height(φX); products require 2B, so final right side is 2(2H+2m²d height(φX)+cost K+1+log[F:ℚ]) | Both factors 2 accounted for | None |
| 3.11(a),(b), realisation and scaling | P = 0; p = 5,abs(x) = 25,abs(y) = 125; n = 0 | green(0) = abs(1) = 1; abs(x/y) = 25/125 = 1/5 = ρ(P); exp(−0 log green) = 1 and asum(−0 log green) = 0 | No zero denominator; exceptional places remain in S | None |
| 3.11(c),(d), grids | n = 0,1; n = 2 at p = 5 with three or four grid points forbidden | For n = 0 choose τ = P, distance 0. For n = 1 choose τ = 0. For n = 2, three nonzero points leave Q = 0 with distances 1; all four force distance 0 for each candidate. abs(0) = 0 ≠ 1 excludes n = 0 in (d) | Strict count is sharp | None |
| 3.11(e), transport | Identity pad isometry | green(0) = 1 on both sides, ρ(0) = 0 on both sides; nonzero near-origin value 1/5 stays 1/5 | Correct direction of isometry | None |
| Planned Layer 0 addition | Translation by A; torsion test point Q off zeros; k = 1 | Pull-back of (0) has support −A; sum ĥ(Q−R_i) = sum ĥ(R_i), ĥ(Q) = 0; k = 1 gives d_v = 0 | Direction and summed constants agree | None |
| Planned Layer 5 addition | ℙ¹, s = x₀−x₁ or 2x₀−x₁; vertical coefficients −2,1 with component degrees 1,1 and multiplicities 1,1 | Height inequalities 0 ≤ log 2 and log 2 ≤ log 3; vertical sum −1 ≥ (−2)·2 = −4, so negated contribution log p ≤ 4log p | Signs remain correct for negative vertical coefficients | None |
| Planned Layer 5 elliptic case | M = O(N·0),N ≥ 1 | I(M;div s) = N sum ĥ(R_i); I(M²;E) = 0; degree = N; division by N yields sum ĥ(R_i) ≤ sum n_v b_v | Matches the promised bound | None |

### Source verification

All eleven seeded targets were reopened against OAI26lib at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. The locators are declarations, so no printed page or theorem number applies to those files. The following table gives the source signatures read; the source paths are relative to `lean/OAI/NumberTheory/`. The README agrees with these hypotheses. R01 concerns the plan's abbreviation of the scalar law.

| Target | Source locators opened | Result |
| --- | --- | --- |
| 2.1 | ShaFiniteness/Section/Basic.lean: raiseS, lowerS, sectsEquiv, finrank_Sects, Sects.pull, feeS and its product, power, pull-back, scalar, sum and ultrametric laws | Positive-degree finrank; nonvanishing lead; degrees and levels match. Clause (d) is the added comparison with the pin. |
| 2.2 | Section/Split.lean: Sects.factor, SplitS, factor, unique, proportional, smul, exists_of_sum, exists_split, exists_normalized | General factorisation allows multiplicities; SplitS explicitly has nonzero and injective fields. smul requires a nonzero scalar. |
| 2.3 | Section/Operations.lean: sigmaS, xS, feeS_xS, feeS_xS_unit, exists_xS_even, pairS, feeS_pairS, Sects.pairS, covariant_pairS | Patched origin, even degree, finite-world unit bound and A defined over K agree. |
| 2.4 | Section/Balance.lean: algebraic_zero, SplitS.balance, split_sigmaS, delta_distribution; Section/Height.lean: SplitS.sum_height_le, sum_height_le_arch | Covariance, field-finite majorant, splitness and no-error conclusion agree. Height lines 25–71 give precisely the amplification route. |
| 2.5 | Section/Eigen.lean: eigS, eigS_add, map_eigS, eigS_independent, span_eigS, feeS_eigS, green_grid_bound, feeS_eigS_bound; Section/Monomials.lean: monS, expansion, conj, span_monS, cheap_span_Sects | Nonzero m for the basis, character orientation, exponent 2m²d and explicit cost agree. |
| 2.6 | Section/Pencil.lean: avoid, free, avoid_two, pencil_pair, pencil, pencil_span, free_of_span; Section/Eval.lean: eval_pairs_span | Counts #s+2, #s+4 ≤ 2m²d, #ι+3 ≤ 2m²d and d < n agree with the README. |
| 2.7 | Section/Perturb.lean: delta_mid, delta_add_lt, delta_add_le, ne_of_probe, root_near, split_near | Strict radius comparison, nonempty finite family, separation and probe direction agree. probe_of_approx is expressly not restated. |
| 2.8 | Section/Twist.lean: nsmul_twist, conj_twist, covariant_untwist, Covariant.untwist, mem_twist, feeS_conj_twist, Covariant.fee_twist; Section/Descent.lean: traceFn, Covariant.trace, of_trace_mem | K-equivariance, action laws, transported world and spanning coefficient set retained. General descent is cited at its owner. |
| 2.9 | Section/Small.lean: SmallS, SmallSpan, fin, arch, mem_span_smallS_of_trace, smallSpan_of_split_field | Rational equivariance, split-field assumptions and threshold agree; lines 78–108 provide the stated constant. |
| 2.10 | Section/Relative.lean: orbit_span; Section/Discriminant.lean: orbit_discr_eval, section_discr | Algebraicity, injective φ, orbit bound, degree threshold and both factors 2 agree; lines 68–91 supply the B and product evaluation route. |
| 3.11 | ShaFiniteness/Green/Scale.lean: green_realize, green_scale; Pad/Grid.lean: near_grid, grid_far; Pad/Iso.lean: PadIso, inv, padMap, map_padQ, map_local, green, rho, toRep | Good-prime conditions are local to their stated clauses; scaling retains bad primes; n = 0 proximity and prime-to-p avoidance agree. |

OAI26TSF was read at §2.2 and Definition 2.7, printed p. 20; Definitions 2.9–2.10 and the following bound, p. 22; Lemma 2.13, p. 28; and Lemma 2.16, p. 34. Extraction lines 1047–1078, 1381–1388 and 1658–1667 support the manuscript comparisons. They do not replace the more specific formal-library statements. The named place-data instance is present as a constructed theorem in OAI26lib, RankCircuits/Place/Complete.lean, placeAPI, lines 88–97; that textual check is not a rebuild of its import closure.

Chambert-Loir–Thuillier, Théorème 1.4, printed p. 5 of arXiv v2, extraction lines 220–229, gives the divisor/intersection equality for admissible metrics. With M = L and semipositivity, its measure is positive and the sup-norm inequality follows with the stated sign. The publication is Annales de l'Institut Fourier 59 (2009), no. 3, 977–1014, verified in the [Numdam journal record](https://www.numdam.org/item/AIF_2009__59_3_977_0/). The source manifest has one key for this work with both arXiv and DOI identifiers. No new source was needed, no manifest entry was changed, and no explicitly unverified locator was left without an attempted reading.

### Pinned declarations and ownership

The pins in `lake-manifest.json` are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. These declarations and their surrounding hypotheses were opened:

| Declaration | File and line at the pin | Content and limit |
| --- | --- | --- |
| Module.Dual.exists_forall_mem_ne_zero_of_forall_exists | Mathlib/Algebra/Module/Submodule/Union.lean:106; hypotheses at 88 | Finite family, infinite field, one vector in the given submodule avoiding all kernels. It does not own the specialised section pencil theorem. |
| WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff | TauCeti/AlgebraicGeometry/EllipticCurve/Affine/FunctionField/Genus.lean:151; ellipticity at 145 | p+qy description with natural-degree bounds and the q = 0 exception. It does not identify patched torus functions with rational functions. |
| WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity | Same file:220 | Dimension n for n ≥ 1. The constant-space case is separate. |
| TauCeti.Isogeny.divisorPullback_mulByIntIsogeny_ofPoint | TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/MulByInt/DivisorPullback.lean:143; separable-closure context at 137 | Pull-back is the fibre sum when the integer is nonzero in the field. Characteristic zero and k ≥ 1 supply that here. |
| TauCeti.thetaSections | TauCeti/Analysis/Complex/Theta/Sections.lean:55 | Entire functions on ℂ with two quasiperiod laws. No adelic canonical value, twisted smallness or patched T²-function carrier is included. |

Object searches covered the pins, main, board packages and indexed open roadmaps, using section spaces, small spans, canonical values, Néron translation and divisors of sections. The relevant existing theta and Riemann–Roch objects are cited, and no second owner of the new patched-section statements was found. The present roadmap is absent from main. The overlap check reports no second copy, dropped cited id, conflicting revision or supplier-id collision. The open revision of HeightsRationalPointsAndObstructions has other work on sup norms of section lattices; its existence does not replace the supplier on main or establish ownership of the proposed divisor bound.

The closest scopes were read: EllipticCurveEnvironments, pull request 9292, §§2.5–2.7 and scope; PressureLawsAndTaggedPacketsPartIII, pull request 8415, scope lines 506–530; PressureLawsAndTaggedPacketsPartVII, pull request 8434, scope lines 436–465; ActivationOfProjectedProducts, pull request 9034, scope lines 604–630; and TateShafarevichFiniteness on main. The first supplies the cover-theta constructions; the last owns the period/exponent reductions. The pressure and activation constructions are different objects. The closest-by-results list is empty.

Overlap check: read EllipticCurveEnvironments, TateShafarevichFiniteness, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartVII, ActivationOfProjectedProducts; theta-section foundations belong to EllipticCurveEnvironments and are imported; Tate–Shafarevich period/exponent reductions belong to TateShafarevichFiniteness; the other three share no object owned here.

### Supplier order and the planned additions

Every Needs line and supplier contract was read. At the available EllipticCurveEnvironments head, §§1.1, 1.3, 2.5, 2.6, 2.7, 3.10 and 4.11 provide the grids/divisibility, phase/pairing, theta data, calculus, factorisation, coordinate model and metric laws used here. In `TauCetiRoadmap/EllipticCurveEnvironments/README.md` they begin at lines 43, 86, 146, 177, 199, 291 and 327. In particular, the lattice lead has absolute value 1 and N(0) = 0; the weight identity does not incorrectly use δ(0) in place of green(0).

The main-branch comparisons were resolved in `TauCetiRoadmap/HeightsRationalPointsAndObstructions/README.md`, §§0.23–0.24 at lines 440–466, §1.18 at 910, §§5.17a–5.17b at 2758–2807 and §5.17g at 2883. They supply canonical metrics, local-height laws, torsion specialisation, intersection recursion, model limits and canonical heights. `TauCetiRoadmap/EllipticFunctionsLiouvilleTheory/README.md`, §3.2 at 435, supplies the Abel comparison; `TauCetiRoadmap/CanonicalModelsAndGonality/README.md`, §3.7 at 730, supplies the canonical-ring comparison, while the pencil addition attributed to the unavailable Part II cannot be certified here; `TauCetiRoadmap/EllipticCurves/README.md`, §4.2 at 1117, supplies the reduction/formal-kernel background.

Both planned additions have the owner HeightsRationalPointsAndObstructions on main. Its named layers exist and end at §§0.35 and 5.20. The first is stated for abelian varieties and Néron functions, then specialises to elliptic translation and distribution; the second is stated for integral projective varieties and ample semipositive adelic bundles. They are general statements, not merely assertions about this theta model. Their listed prerequisites provide the local-height laws and arithmetic recursion; the model-limit notion fixes a common good model outside finitely many places. The README calls them additions and explicitly says that no route here uses them. No written unit is due at the design stage.

Dependency command output:

```
candidate: EllipticCurveTorsorPointsPartIII is not in the merge order yet; checked as if placed after EllipticCurveEnvironments (the intake inserts it when its design is accepted)
depcheck: 174 roadmaps, 1011 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The section command returned the following final lines:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 65 finding(s) against ade3dc52756a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every diagnostic is UNRESOLVED with the reason “no roadmap has that name”. The complete distribution is:

| Supplier | UNRESOLVED rows |
| --- | ---: |
| EllipticCurveEnvironmentsPartII | 19 |
| EllipticCurveTorsorPoints | 16 |
| LocalDifferentsThroughEmbeddings | 12 |
| LocalDifferentsThroughEmbeddingsPartIII | 10 |
| EllipticCurveEnvironmentsPartIII | 7 |
| SmallSectionsOnAmbientAbelianVarietiesPartIII | 1 |

There is no section CYCLE, HELD, NO-NEEDS or UNSECTIONED diagnostic. These are the same settled supplier-availability limitation, not new findings or false positives. The proposed additions are not unresolved gaps in this design. Present supplier citations were checked at main or the named open head; unavailable ones are expressly not certified by this report.

### Headlines and downstream use

The three headlines are the total height of zeros (2.4(c)), small spanning sections (2.9(c)) and the root-discriminant bound (2.10(b)). Their hypotheses and conclusions appear in the README and plan. This is a design, with no Suggested.lean: elaboration is **not available (this lane does not elaborate)**. No binder-retention result, one-tactic probe or passing Lean build is claimed. There is no sorry'd data, set_option, substitute headline or Lean padding in these design files; proposed plan API names are not claims that a Lean file already declares them.

The following providers are the explicit contracts in the design. For the six unavailable family suppliers they identify the intended filed interface, not independently verified current section headings.

Downstream use: total height of zeros, 6 clauses: nonzero section and m²d distinct zeros → 2.2(b); canonical values at all worlds → 2.1(c); covariance over alg → LocalDifferentsThroughEmbeddingsPartIII §1.5(a); field-finite B and asum → LocalDifferentsThroughEmbeddings §§4.11–4.12; point height → EllipticCurveTorsorPoints §2.4; exact inequality → 2.4(c), using distribution and amplification.

Downstream use: small spanning sections, 7 clauses: m ≥ 1 and twist killed by m → 2.9(c), EllipticCurveTorsorPoints §3.6; zero over K and K containing G_m → the explicit assumptions of 2.9(c), EllipticCurveTorsorPoints §§2.2 and 3.6; rational equivariance and both local bounds → 2.9(a); traces and descent → 2.8 and LocalDifferentsThroughEmbeddingsPartIII §1.5; adelic cost and its class instance → LocalDifferentsThroughEmbeddings §3.8, small integer span → LocalDifferentsThroughEmbeddingsPartIII §1.2(b); explicit C → 2.9(b); uniform threshold and spanning conclusion → 2.9(c).

Downstream use: root discriminants from sections, 8 clauses: algebraic X, finite orbit and field F → EllipticCurveTorsorPoints §§2.2 and 3.6–3.7; injective φ and algebraic φX → 2.10(b); #O ≤ m²d and 3 ≤ m²d → 2.10(b), product evaluation → 2.6(d); spanning S → 2.10(b); equivariance of evaluations → 2.10(b); relative span → SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8(a), cited in 2.10(a); canonical-value-to-height conversion → 2.1(c) and EllipticCurveTorsorPoints §2.4; discriminant inequality and constant → 2.10(b), from the same supplier's §3.8(b).

The all-world estimates retain the slack and exceptional-place terms. The good-prime restrictions in elementary local realisation and grid statements match their sources; they do not replace the all-world headlines. The plan is mathematical and contains no computational algorithm. The named owners of traces, relative spans and pad isometries are retained.

### Fidelity to the filed text

The specification compared is board issue 42645. The six repaired Checks are additions to it, so their corrections do not change a filed theorem. The remaining difference is R01 in the plan's scalar law; the README carries that filed restriction correctly.

| Filed section in board issue 42645 | Design location | Outcome |
| --- | --- | --- |
| Scope | Summary; scope and ownership | Reworded; same elliptic scope and end goal |
| Statuses | Conventions; individual status lines | Same T1 status and named instance |
| Notation | Conventions | Reworded; same objects and normalisations |
| Owned elsewhere | Scope and supplier contracts | Cited at the filed owners |
| §1 | 2.1(a)–(c) | Reworded; positive-level convention explicit |
| §2 | 2.2 | README reworded; plan's missing c ≠ 0 is R01 |
| §3 | 2.3 | Reworded |
| §4 | 2.4; both planned additions | Reworded; exact bound and general comparisons retained |
| §5 | 2.5 | Reworded; explicit constants retained |
| §6 | 2.6 | Reworded; counts and strict pencil inequality retained |
| §7 | 2.7 | Reworded; separated centres, probes and uniqueness retained |
| §8 | 2.8 | Reworded; general trace/descent cited at LocalDifferentsThroughEmbeddingsPartIII §1.5 |
| §9 | 2.9 | Reworded; rational equivariance and class-instance status retained |
| §10 | 2.10 | Reworded; relative span cited at SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8 |
| §11 | 3.11 | Reworded; pad-isometry owner retained |
| §12 | Relation to the manuscript | Reworded; formal-library and manuscript statements distinguished |
| Why it matters | Summary and downstream consumers | Same finiteness goal and Parts IV–V chain |
| Sources | References and manifest | Same works; corrected publication metadata retained |

Filed text: 18 sections compared; departures: R01 (plan only).

Source independence: 16 passages compared with 3 sources, with no copied expressive prose found. These are the eleven sampled sections, the four manuscript-comparison paragraphs and the planned divisor-height comparison. OAI26lib has the largest share: 14 of 21 explicit source-name occurrences before References (6 OAI26TSF and 1 Chambert-Loir–Thuillier). Its file arrangement and the manuscript contents, printed p. 15, were compared: no chapter-for-layer mapping. Sections 2.1→2.2→2.4, 2.5→2.8→2.9, 2.6→2.10 and 2.4→3.11 have explicit mathematical dependencies; the design groups eighteen formal files into eleven mathematical sections.

Research link: The section-height, spanning and discriminant estimates feed the Tate–Shafarevich programme of OpenAI (2026), OAI26TSF §2.2 and Lemmas 2.13 and 2.16, as the README states. The general intersection comparison is Chambert-Loir–Thuillier (2009), Théorème 1.4. These source passages were read.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal collection's unrefereed status and research fit here. All three headlines occur in the named formal declarations; the field is arithmetic geometry. The added general intersection comparison is supported by Chambert-Loir–Thuillier, Annales de l'Institut Fourier 59 (2009), 977–1014. The pinned theta and elliptic Riemann–Roch APIs supply concrete lower interfaces.

## Beyond the filed text

Section 2.1(d) adds the explicit Riemann–Roch comparison with the pin; the Checks and convention witnesses are additional; the manuscript comparison has additional explanatory items; and the planned Layer 5 statement adds the Chambert-Loir–Thuillier comparison. The constants in 2.5 and 2.9 and both general supplier additions are already requested by the filed text. The revised tests add exclusions already present in their README Checks.

## Not verifiable

- EllipticCurveEnvironmentsPartII, EllipticCurveEnvironmentsPartIII, EllipticCurveTorsorPoints, LocalDifferentsThroughEmbeddings and SmallSectionsOnAmbientAbelianVarietiesPartIII have filed/triage material but no accessible design in the available board packages or supplied open heads. LocalDifferentsThroughEmbeddingsPartIII has no available package folder. Their precise design headings and contracts therefore cannot be independently certified. The board-package index was read before this conclusion.
- In particular, the claimed owner section for the place-data instance, LocalDifferentsThroughEmbeddings §3.8(g), and the canonical-metric comparison attributed to the Remark of EllipticCurveTorsorPoints §2.3 cannot be checked against those designs. The source's placeAPI declaration was read; that does not substitute for the missing supplier text. The filed statuses are preserved.
- No Lean elaboration, binder check or padding probe: this lane does not elaborate, and the design has no Suggested.lean.
- Ownership against open work was checked by object searches and the closest scopes, not by reading every open roadmap in full. No new unread mathematical source was identified.

Automatic checks set aside as false positives: none. The 65 unresolved citations are genuine availability limitations covered by the previously settled sequencing issue.

## Source issues

- none

## For the human reviewers

- Sequencing: 65 citations to six family supplier designs remain unresolved. Their earlier finding is settled as not actionable here; their availability remains relevant to integration.
- Licence: OAI26lib and OAI26TSF are recorded as Apache-2.0, while the formal files inspected lack individual copyright headers. This design states mathematics in prose and contains no adapted Lean file.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "6ffc722018d0a02801d5e494252aa873c987876a", "job": "REV-DESIGN-EllipticCurveTorsorPointsPartIII~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
