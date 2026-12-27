<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47505#issuecomment-8119037856 -->
Review (codex) of 681e4c1

Verdict: needs_changes

**Source independence:** 16 passages compared with 3 sources; no expressive reuse identified. Largest share OAI26lib, 14 of 21 explicit keyed source citations before References (OAI26TSF six, Chambert-Loir–Thuillier one). Contents compared with OAI26TSF and the OAI26lib file grouping: the two mathematical layers are not a reproduction of the manuscript's contents; the section order shared with formal files is supported by the stated dependencies.

**Research link:** The height, small-span and discriminant targets support the arithmetic-geometric Tate–Shafarevich programme of OpenAI (2026), as the README and OAI26TSF §2.2 explain. The divisor-height comparison uses Chambert-Loir–Thuillier (2009), Théorème 1.4, connecting the local section bounds to adelic intersection theory.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal collection's unrefereed status and research fit here. Its declarations carry all three headlines and central notions. The field is arithmetic geometry; the intersection comparison is Chambert-Loir–Thuillier, Annales de l'Institut Fourier 59 (2009). Pinned elliptic Riemann–Roch and theta spaces give concrete library contact.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The plan's product-avoidance clause must exclude the point where the product is normalised from its prescribed zeros.

   An implementer following clause (b) of target 2.6 would have to make the same product both zero and one. In `packages/EllipticCurveTorsorPointsPartIII/design/plan.json`, line 362, clause (b) assumes only “#s + 4 ≤ 2m²d”; the hypotheses at lines 363–367 do not impose P ∉ s. For m = 1, d = 3, P = 0 and s = {0}, the numerical hypothesis is 5 ≤ 6, but the conclusions give f(0)g(0) = 1 and f(0)g(0) = 0. Clause (a)'s antecedent is inside its own implication and does not supply this assumption to clause (b). OAI26lib, ShaFiniteness/Section/Pencil.lean, avoid_two, lines 55–57, explicitly takes P ∉ s.

   Add P ∉ s to clause (b), matching README 2.6(b), line 205, and the filed §6(b) of board issue 42645. This also repairs a departure from the filed hypothesis. The counterexample is then excluded; with the same m, d and P but s empty, f = g = −mon_3 works, since mon_3(0) = −1, and the zero condition on s is empty. No README target needs changing.

2. **F02** (P2) The level-one small-section Check uses an archimedean scalar factor at finite worlds.

   The Check's displayed canonical value contradicts the scalar law that makes its finite-place estimate work. In the first Check of 2.9, `packages/EllipticCurveTorsorPointsPartIII/design/README.md`, line 292, the canonical value of a_E²·σ_E is said to be a_E²·δ_w. The definition and scalar law in 2.1(c), and OAI26lib, ShaFiniteness/Section/Basic.lean, feeS_smul, lines 166–168, instead give |a_E|_w²·δ_w. Operations.lean, feeS_sigmaS, lines 38–42, supplies the remaining factor δ_w.

   This is a strict discrepancy at a world over 2. That prime is never good, so s_w = max(2,C_geo) ≥ 2; |a_E|_w s_w ≤ 1 forces a_E = 2^r u with r ≥ 1 and u an odd positive integer. At a nonzero point with δ_w(P) = q > 0, the actual value is 2^(−2r)q, while the displayed expression is 2^(2r)u²q, at least sixteen times as large. These facts follow also from OAI26lib, RankCircuits/EC/Metric.lean, slack_fin, lines 60–61, and ShaFiniteness/Green/Clear.lean, clear_slack, lines 20–35. Replace only “its canonical value is a_E²·δ_w” by “its canonical value is |a_E|_w²·δ_w”. On the same instance the corrected expression equals the actual value, and δ_w ≤ s_w ≤ s_w² gives the stated bound. The archimedean estimate is unchanged.

3. **F03** (P2) The supplier summary states affine coordinate identities at the origin without their necessary restrictions.

   The purported exact contract would let an implementer apply formulas where they are false. In `packages/EllipticCurveTorsorPointsPartIII/design/README.md`, line 420, the EllipticCurveEnvironmentsPartII summary states ρ²·max(1,|x|) = 1 and ρ³·max(1,|y|) = 1 without excluding the origin. At P = 0 the conventions give x(0) = y(0) = ρ_w(0) = 0, so both left sides are 0 and the right sides are 1. OAI26lib, RankCircuits/EC/Disk.lean, rho_x and rho_y, lines 62–72, require both a finite world and P ≠ 0. The same summary states the chordal identity without excluding P = 0 or Q = 0. For P = 0 and Q ≠ 0 it gives 0 = δ_w(Q)δ_w(−Q) > 0. Metric.lean, chordal, lines 122–124, explicitly excludes both points. The routes of README 2.3 and 2.7 already retain these exclusions.

   Restore the domains in this summary: the two coordinate equalities hold at finite worlds for P ≠ 0; the chordal identity holds for P,Q ≠ 0. Also retain “at finite worlds” in the immediately adjacent small-disc assertion δ = ρ when ρ < 1, as required by Metric.lean, delta_small, lines 110–120. The origin counterexamples are then excluded. For example, at a good place over 5 with |x(P)| = 25 and |y(P)| = 125, the corrected coordinate equalities read (1/5)²·25 = 1 and (1/5)³·125 = 1. For the corrected chordal identity, P = Q ≠ 0 gives 0 = δ_w(2P)δ_w(0) = 0. This finding concerns the summary's own mathematical assertions, not the unavailable supplier design.

**Summary.** The previous scalar-law finding is repaired, but three further P2 findings require changes: a missing avoidance hypothesis in the plan, an incorrect local scalar factor in a Check, and missing domain restrictions in a supplier summary. The eleven sampled sections and three headline statements were checked against the formal source, with the supplier-availability limitation recorded below. There are no small corrections and no format notes.

## Previous findings and repairs

The previous review's sole finding, F01 in its opening list and R01 in its detailed discussion, is **repaired**. Plan target 2.2(b), line 119, now says “cf split with zeros R for c ≠ 0”. Its locator, line 126, now includes “SplitS.factor, SplitS.eq_zero, SplitS.smul”. These agree with README 2.2(b), line 88, and with OAI26lib Split.lean: SplitS.ne at line 55 and SplitS.smul at lines 80–86. For m = 1, d = 0, f = 1 and R empty, c = 0 produces the excluded zero section, while c = 2 produces the split constant 2, with zero zeros and positive factor constant |2|_w.

The repaired scalar pattern was checked in the other scalar laws, the split-section definition, proportionality, balance, root location and smallness. Proportionality correctly permits the zero multiple for g = 0. The unrestricted scalar law for fee also correctly permits c = 0. R02 is a different scalar-normalisation error; R01 records another omitted exclusion in a plan implication. The previously repaired distinctness, positive-degree dimension, nonzero height-headline section, positive pull-back index, probe direction and rational twist-equivariance remain in place.

The earlier finding about unavailable family designs remains settled as not actionable in this package because of sequencing. The new availability of LocalDifferentsThroughEmbeddings resolves twelve of the former diagnostics. No evidence found here refutes the stated sequencing reason for the other five designs; it is not re-raised. The two planned supplier additions are reviewed as plans, not demanded as written units.

## Verified sound

The README, all eleven plan targets and their APIs/tests, both planned additions, the manifest, and the filed specification were read. All eleven seeded sections were reopened against their source declarations. The unchanged material was compared with the earlier computed adversarial rows; no assertion was accepted solely from an earlier “checked” summary. The following are mathematical computations, not Lean executions.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 2.1(a): lowering and dimension | d = 0; (m,d) = (1,1),(1,2),(2,1) | lower(raise f)(P) = f(P)·lead(mP̃)^d/lead(mP̃)^d = f(P); dimensions 1 for constants, then 1,2,4 = m²d | Nonzero denominator and positive-degree restriction retained | None |
| 2.1(b),(c): products, scalar, pull-back, sum | σ_E pulled back by 2; c = 0,2; empty sum | Pull-back has 4 zeros and degree 4; fee(0f) = 0; fee(2f) = \|2\|_w fee(f); empty sum 0 ≤ loss_w(0)r for r ≥ 0 | Correct degree/level tracking | None |
| 2.1(c),(d): lattice value and leading coefficient | d = 0,1,2,3; lift (1,0) | Origin values c₀,0,c₂,−c₃; \|lead(1,0)\| = 1 = green(0)exp(N(0)); unpatched x has 0 where degree 2 requires 1 | Patch and sign distinguish the object | None |
| 2.2(a),(c): factors and prescribed zeros | Constant 2; m = d = 1 | Empty product 1 gives c_w = \|2\|_w; degree-one zero sum is R, hence R must be 0; fee σ_E = δ_w | Empty case and Abel condition agree | None |
| 2.2(b): repaired scalar law | f = 1,d = 0,c = 0 or 2 | 0f = 0 is not split; 2f ≠ 0 has 0 = m²d zeros; factor constant changes by \|2\|_w > 0 | Previous finding repaired | None |
| 2.2 two-zero Check | y² = x³ − x,R = (0,0); y² = x³ + 1,R = (0,1) | First: R = −R, one distinct zero with multiplicity 2. Second: R and −R = (0,−1) distinct, and 2R = −R ≠ 0 | 2R ≠ 0 excludes the wrong instance | None |
| 2.3(a)–(c): elementary values | P = 0,d = 0; good p = 5, \|x\| = 25 | fee σ_E(0) = 0 = δ(0); fee x_E(0) = 1; fee 1 = 1; near-origin fee x_E = 25·(1/5)² = 1 | Patched values and finite-world unit bound agree | None |
| 2.3(d): paired translation | A = 0 | c(P,0) = 1 and green(0)^(2d) = 1; both sides equal fee f(P)fee g(P) | Direction and normalisation agree | None |
| 2.4(a),(b): balance and distribution | f = 2,d = 0; k = 1; k = 2,p = 5,ρ(P) = 1/5 | log 2 + log(1/2) = 0; k = 1 gives D = 0; product at k = 2 is (1/5)·1·1·1 = 1/5 = ρ(2P) | Sign and product formula agree | None |
| 2.4(c),(d): height headline | Empty zeros; amplification by k | Empty height sum 0; error after division is m²d·asum(L)/k² → 0; asum(winf H) = H | Exact bound, no surviving error | None |
| 2.4 two-zero height Check | a = 0,b = 1,c = 0 or −1 | c = 0 gives y = ±1, two torsion points, total height 0 and ht(c) = 0; c = −1 gives y = 0 and one doubled zero | c³ + ac + b ≠ 0 is necessary and present | None |
| 2.5(a)–(d): eigen-sections | m = 1,2,3; t = (1/3,0),s = (0,1/3) | eig₀ = σ_E for m = 1; 4 eigenvectors at m = 2 match dimension 4; χ₃(t,s) = exp(−2πi/3), inverse of the reversed convention | Basis size and character sign agree | None |
| 2.5(e),(f): monomial cost | d = 0; m = 1 | Constant 1 has fee 1 = s⁰ = exp(C·0); clearing yields (\|a_E\|_w s_w)^(2d) ≤ 1 at finite worlds | Zero exponent and scalar factors correct | None |
| 2.6(a),(c): avoidance and pencil | m = 1,d = 2,s = {Q},P = −Q,2Q ≠ 0; n = 2,3 | f(Q) = f(−Q), while #s+2 = 3 > 2; at n = 2 products span 1,x,x², dimension 3 < 4; at n = 3 products span 1,x,x²,y,xy, dimension 5 | The README exclusions are substantive | None |
| Plan 2.6(b) | m = 1,d = 3,P = 0,s = {0} | 1+4 = 5 ≤ 6, but normalisation requires fg(0) = 1 and vanishing requires fg(0) = 0 | False without P ∉ s | R01 |
| 2.6(d): evaluation products | Empty family; N = m²d = 3,#ι = 3; N = 2,#ι = 2 | Empty target dimension 0; 3+3 = 6 = 2N; 2+3 = 5 > 4 for the excluded small case | Threshold agrees | None |
| 2.7(a): strict radius | P = Q = 0; P = Q ≠ 0,ρ(P) = 1/5 | At 0 both sides 0; at the allowed negative-control point δ(P)² = 1/25 > 0 = δ(2P)δ(0) | Strict hypothesis needed and retained | None |
| 2.7(b),(c): probes and separation | r ≤ 0; positive r with m²d centres | r < 0 permits no probe; r = 0 makes probe = centre and fee < itself impossible; for positive r, two centres assigned one root would have distance < r, contradicting ≥ r | Probes exclude vacuity; m²d distinct roots exhaust degree | None |
| 2.8: conjugation and descent | Trivial twist; cocycle in G₂; K = ℚ | twist_g P = gP when coc = 0; 2coc(g) = 0 gives 2twist_g P = g(2P); tr₁f = f and tr₀f = 0 over ℚ | Correct action direction and coefficient span | None |
| 2.9(c): small spanning headline | K = ℚ,m = 1; degree-n trace | adelicCost ℚ = 100 and threshold 100+C; n·exp(cost+1)·a_E²m²M² = exp(log n+cost+C+2log m), M = max(2,C_geo) | Explicit constant and quantifiers agree | None |
| 2.9 first Check | p = 2,a_E = 2^r u,r ≥ 1,δ(P) = q > 0 | Actual 2^(−2r)q; printed 2^(2r)u²q; ratio 2^(4r)u² ≥ 16 | Local scalar factor incorrect | R02 |
| 2.9 eigen-cost Check | m = 3,archimedean | loss(9) = 9; 9s_w² ≤ 9a_E²M² = exp(C−1+2log 3) | Correct archimedean restriction | None |
| 2.10(b): discriminant headline | B = winf H − d log green(mφX) | asum B = H+m²d height(φX); products cost 2B; final RHS 2(2H+2m²d height(φX)+cost K+1+log[F:ℚ]) | Both factors 2 accounted for | None |
| 2.10 point-over-K Check | Trivial twist,X = 0,φ = id,m = 1,d = 3 | Orbit size 1 ≤ 3; height(0) = 0,F = K; nonzero evaluation and product formula give 0 ≤ H | Reduces to rdLog K ≤ 2(2H+cost K+1+log[K:ℚ]) | None |
| 3.11(a),(b): Green realisation and scaling | P = 0; p = 5,\|x\| = 25,\|y\| = 125; n = 0 | green(0) = \|1\| = 1; \|x/y\| = 1/5 = ρ(P); green(P)^0 = 1 and n height(P) = 0 | No pole division at the origin; bad places remain in S | None |
| 3.11(c),(d): grids | n = 0,1,2; p = 5 | n = 0: τ = P gives distance 0; n = 1: τ = 0; 3 excluded points of G₂ leave the fourth at distance 1; all 4 force a zero distance | Strict count sharp; \|0\| = 0 excludes n = 0 in (d) | None |
| 3.11(e): isometry | Identity isometry | green(0) = 1 on both sides; ρ(0) = 0 on both sides; 1/5 near-origin value stays 1/5 | Transport direction agrees | None |
| Supplier coordinate summary | P = 0; P = 0,Q ≠ 0 | Coordinate products 0²·1 = 0 and 0³·1 = 0 versus 1; chordal left side 0 versus δ(Q)δ(−Q) > 0 | Missing domains are mathematically consequential | R03 |
| Planned Layer 0 addition | Translation by A;k = 1; torsion test Q away from zeros | τ_A⁎(0) is supported at −A; Σĥ(Q−R_i) = Σĥ(R_i),ĥ(Q) = 0; k = 1 gives d_v = 0 | Translation sign and global constants agree | None |
| Planned Layer 5 addition | ℙ¹,s = x₀−x₁ or 2x₀−x₁; vertical coefficients −2,1 of degree/multiplicity 1 | Bounds 0 ≤ log 2 and log 2 ≤ log 3; vertical sum −1 ≥ (−2)·2 = −4, so negated contribution log p ≤ 4log p | Sign also correct for negative vertical coefficients | None |
| Planned elliptic divisor-height case | M = O(N·0),N ≥ 1 | I(M;div s) = NΣĥ(R_i),I(M²;E) = 0,deg M = N; divide by N to get Σĥ(R_i) ≤ Σn_v b_v | Normalisation agrees with headline comparison | None |

### Source verification

OAI26lib was read at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. All eighteen sampled formal files were available as cached text at that commit, including the files beyond Height.lean named by the manifest's single library key. The table lists the mathematical declarations read; these are source-file locators, so printed theorem/page numbers do not apply. Section paths below are relative to lean/OAI/NumberTheory/ShaFiniteness/.

| Target | Locators read | Hypotheses and conclusion checked |
| --- | --- | --- |
| 2.1 | Section/Basic.lean, raiseS, lowerS, sectsEquiv, finrank_Sects, Sects.one/mul/pow/pull, feeS and its laws | Positive-degree dimension, nonzero lead, levels, degrees, scalar absolute values, finite sums and ultrametric hypothesis. The additional comparison (d) was checked against the pin. |
| 2.2 | Section/Split.lean, Sects.factor/factor_one/finite_zeros; SplitS, factor, eq_zero, smul, unique, proportional, exists_of_sum, exists_split, exists_normalized | Nonzero section, number of zeros, injectivity for splitness, nonzero scalar, nonzero normalising value, zero-sum condition. |
| 2.3 | Section/Operations.lean, sigmaS, xS, their membership/equivariance/fee laws, exists_xS_even, pairS, feeS_pairS, Sects.pairS, covariant_pairS | Patched origin, even degree, good-prime scope of (c), degree doubling, and A defined over K. |
| 2.4 | Section/Balance.lean, algebraic_zero, SplitS.balance, split_sigmaS, delta_distribution; Section/Height.lean, SplitS.sum_height_le and sum_height_le_arch | Covariance, splitness, field-finite majorant, all-world bound and no-error conclusion. Height lines 25–71 implement the stated amplification. |
| 2.5 | Section/Eigen.lean, eigS, eigS_zero/add, map_eigS, eigS_independent, span_eigS, feeS_eigS, green_grid_bound, feeS_eigS_bound; Section/Monomials.lean, monS, expansion, conj, span_monS, cheap_span_Sects | Nonzero m for basis, pairing direction, transport, exponent 2m²d and clearing factor. |
| 2.6 | Section/Pencil.lean, avoid, free, avoid_two, pencil_pair, pencil, pencil_span, free_of_span; Section/Eval.lean, eval_pairs_span | Source has P ∉ s, degree/count thresholds and d < n. README agrees; plan clause (b) has R01. |
| 2.7 | Section/Perturb.lean, delta_mid, delta_add_lt/le, ne_of_probe, root_near, split_near | Finite world, strict comparison, separation, nonempty index set, exact number of roots and uniqueness. probe_of_approx is explicitly not restated. |
| 2.8 | Section/Twist.lean, nsmul_twist, conj_twist, covariant_untwist, Covariant.untwist/mem_twist, feeS_conj_twist, Covariant.fee_twist; Section/Descent.lean, traceFn, Covariant.trace/of_trace_mem | Action laws, killed-by-m assumption, rational equivariance, transported world, number field and spanning coefficient subset. |
| 2.9 | Section/Small.lean, SmallS, SmallSpan, SmallS.fin/arch, mem_span_smallS_of_trace, smallSpan_of_split_field | Uniform C, K splitting torsion and the chosen zero, m ≠ 0, rational descent and threshold. Source proof lines 82–108 uses the correct local scalar factor. |
| 2.10 | Section/Relative.lean, orbit_span; Section/Discriminant.lean, orbit_discr_eval, section_discr; ShaAV/Seed/Ram/Orbit.lean, orbit_span, orbit_discr_eval | Algebraic X and φX, injective φ, number-field instance, spanning restrictions, equivariance at X, degree/orbit bounds and both factors 2. |
| 3.11 | Green/Scale.lean, green_realize, green_scale; Pad/Grid.lean, near_grid, grid_far; Pad/Iso.lean, PadIso, inv, padMap, map_padQ, map_local, green, rho, toRep | Good-prime restrictions only where stated; scaling at all worlds, finite exceptional set, n = 0 case, prime-to-p grid avoidance and isometry direction. |

The additional reads for R02–R03 were Basic.feeS_smul, Operations.feeS_sigmaS, Green/Clear.clear_slack, and RankCircuits/EC/Disk.lean and Metric.lean. RankCircuits/Place/Complete.lean, placeAPI, lines 88–97, is a constructed instance in the source text; this is not a rebuild of its import closure.

OAI26TSF was read at §2.2 and Definition 2.7, printed p. 20; Definitions 2.9–2.10 and the following inequality, p. 22; Lemma 2.13, p. 28; and Lemma 2.16, p. 34. These support the four manuscript-comparison paragraphs, including the distinction between Jacobians/local differents and evaluation of a spanning family. The manuscript's formula for a section-cut cycle has the positive logarithmic-supremum term claimed in the README.

Chambert-Loir–Thuillier, Théorème 1.4, printed p. 5 of arXiv v2, extraction lines 220–229, gives the divisor/intersection equality for admissible metrics. With both bundles M and semipositivity, positivity and mass deg_M(X) give the planned inequality with the stated sign. The journal venue, Annales de l'Institut Fourier 59 (2009), no. 3, 977–1014, was independently verified in the [Numdam record](https://www.numdam.org/item/AIF_2009__59_3_977_0/). The manifest distinguishes the arXiv-v2 locator from publication metadata and has one key for the work. No new source or manifest edit was necessary, and no explicitly unverified locator was left unread.

### Library pins, ownership and suppliers

The pinned revisions read from lake-manifest.json are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. All seven distinct backticked identifiers in the README are library declarations, not proposed declarations of this design; each was opened.

| Declaration | File and line at the pin | What it supplies |
| --- | --- | --- |
| Module.Dual.exists_forall_mem_ne_zero_of_forall_exists | Mathlib/Algebra/Module/Submodule/Union.lean:106; standing hypotheses at 88 | One vector in a submodule avoiding a finite family of nonzero restricted forms over an infinite field. |
| Module.finrank | Mathlib/LinearAlgebra/Dimension/Finrank.lean:61 | Natural-number image of the module rank; finite-dimensionality is separately established here. |
| Submodule.span | Mathlib/LinearAlgebra/Span/Defs.lean:48 | Infimum of submodules containing the set. |
| LinearEquiv | Mathlib/Algebra/Module/Equiv/Defs.lean:51 | An invertible semilinear map; specialised to ℂ-linear maps here. |
| WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff | TauCeti/AlgebraicGeometry/EllipticCurve/Affine/FunctionField/Genus.lean:151; ellipticity at 145 | p+qy description with natural-degree bounds and q = 0 exception. |
| WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity | Same file:220 | Dimension n for n ≥ 1, not for n = 0. |
| TauCeti.Isogeny.divisorPullback_mulByIntIsogeny_ofPoint | TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/MulByInt/DivisorPullback.lean:143 | Fibre-sum pullback over a separably closed field with n nonzero in the field. Characteristic zero supplies this here. |
| TauCeti.thetaSections (additional ownership comparison) | TauCeti/Analysis/Complex/Theta/Sections.lean:55 | Entire functions on ℂ with two quasiperiod laws; no patched torus-function carrier, adelic fee or twist-smallness is included. |

Object searches covered the pinned elliptic/theta files, roadmaps on main, indexed open heads and board packages. The existing Riemann–Roch and theta-space objects are cited and compared, rather than given second ownership. The patched functions with all-world norms and the specialised spanning estimates were not found as existing pinned declarations. Searches for Néron translation and divisor-height/supremum bounds found the cited canonical-metric and intersection infrastructure, not a duplicate of either planned unit. The open HeightsRationalPointsAndObstructions revision's section-lattice sup-norm comparison concerns hermitian norms on section lattices, not this divisor-height inequality.

This roadmap's folder is absent from main. The overlap facts were checked: no second copy, dropped cited id, incompatible concurrent change, or conflicting addition id was found. The scopes read were LocalDifferentsThroughEmbeddings (pull request 9539), EllipticCurveEnvironments (pull request 9292), TateShafarevichFiniteness (main and its open text), PressureLawsAndTaggedPacketsPartIII (pull request 8415) and PressureLawsAndTaggedPacketsPartVII (pull request 8434). Their scope passages occur respectively in TauCetiRoadmap/<name>/README.md at lines 531, the scope following its environment layers, 322, 506 and 436. The two pressure roadmaps concern different objects.

Overlap check: read LocalDifferentsThroughEmbeddings, EllipticCurveEnvironments, TateShafarevichFiniteness, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartVII; worlds, adelic sums and place approximation belong to LocalDifferentsThroughEmbeddings; cover-theta calculus belongs to EllipticCurveEnvironments; period/exponent reductions belong to TateShafarevichFiniteness; the pressure roadmaps share no object owned here.

Current supplier citations were resolved as follows. The missing designs are recorded as unavailable rather than certified from their filed texts.

| Supplier | Sections read at the available head | Contract outcome |
| --- | --- | --- |
| EllipticCurveEnvironments, 597216f | 1.1,1.3,2.5–2.7,3.10,4.11; headings in TauCetiRoadmap/EllipticCurveEnvironments/README.md at 43,86,146,177,199,291,327 | Grids, phase/pairing, theta sections and calculus, factorisation, curve model/action and metric axioms support the uses. N(0)=0 and \|lead(l)\|=1 handle the lattice correctly. |
| LocalDifferentsThroughEmbeddings, 233d19e | 1.1–1.2,2.3,3.8,4.10–4.12; headings at 60,93,148,325,432,453,480 of its README | Fixed-field criterion, pads, cost, constructed place-data instance, local absolute values, field-finiteness and adelic sums support the uses. In particular 3.8(g), line 351, now explicitly supplies the formerly unread instance. |
| HeightsRationalPointsAndObstructions, main | 0.23–0.24 at 440–466; 1.18 at 910; 5.17a–5.17b at 2758–2807; 5.17g at 2883 | Canonical metric laws, local-height normalisations, torsion specialisation, intersection recursion, model limits and canonical heights. |
| EllipticFunctionsLiouvilleTheory, main | 3.2, line 435 | Abel condition and sigma-product comparison. |
| CanonicalModelsAndGonality, main | 3.7, line 730 | Canonical-ring comparison; it does not itself certify the pencil addition attributed to the unavailable Part II. |
| EllipticCurves, main | 4.2, line 1117 | Reduction filtration, formal kernel and its complete-field scope. |
| EllipticCurveEnvironmentsPartII/PartIII; EllipticCurveTorsorPoints; SmallSectionsOnAmbientAbelianVarietiesPartIII | Filed/triage material exists in board packages; no available design README or indexed open head | Exact current design contracts cannot be certified. R03 independently corrects mathematics in this roadmap's own summary. |
| LocalDifferentsThroughEmbeddingsPartIII | No design in the available package inventory or supplied heads | Trace, relative-spanning and scaling interfaces remain the settled availability limitation. |

The two planned additions have the owner HeightsRationalPointsAndObstructions on main, and their designated layers end at 0.35 and 5.20. The first is general translation of Néron functions on abelian varieties with elliptic distribution consequences; the second is for integral projective varieties with ample semipositive adelic bundles. They are listed as additions in the README and plan, are not claimed to exist on main, and are not route inputs for the local section proofs. Their routes use the cited canonical-metric and intersection laws; the common model outside finitely many places in 5.17b supplies the adelic condition. No written addition is due at this stage.

### Automatic dependency and section checks

The supplied dependency command returned:

```
candidate: EllipticCurveTorsorPointsPartIII is not in the merge order yet; checked as if placed after EllipticCurveEnvironments (the intake inserts it when its design is accepted)
note: supplier LocalDifferentsThroughEmbeddings of EllipticCurveTorsorPointsPartIII is not in the merge order; it must be inserted before EllipticCurveTorsorPointsPartIII
depcheck: 179 roadmaps, 1070 edges, 0 problem(s)
```

The section command returned the following diagnostics (continued in the second block):

```
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:69: EllipticCurveEnvironmentsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:69: EllipticCurveEnvironmentsPartII §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:69: EllipticCurveEnvironmentsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:69: EllipticCurveEnvironmentsPartII §4.14: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:69: EllipticCurveEnvironmentsPartII §4.15: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:69: EllipticCurveTorsorPoints §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:94: EllipticCurveEnvironmentsPartII §4.15: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:119: EllipticCurveEnvironmentsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:119: EllipticCurveEnvironmentsPartII §2.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:119: EllipticCurveEnvironmentsPartII §4.14: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:119: EllipticCurveTorsorPoints §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:119: EllipticCurveTorsorPoints §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:119: LocalDifferentsThroughEmbeddingsPartIII §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:149: EllipticCurveEnvironmentsPartIII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:149: EllipticCurveEnvironmentsPartIII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:149: EllipticCurveTorsorPoints §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:149: EllipticCurveTorsorPoints §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:149: EllipticCurveTorsorPoints §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:149: LocalDifferentsThroughEmbeddingsPartIII §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:189: EllipticCurveEnvironmentsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:189: EllipticCurveEnvironmentsPartII §3.11: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:189: EllipticCurveEnvironmentsPartII §4.14: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:189: EllipticCurveEnvironmentsPartII §4.15: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:189: EllipticCurveEnvironmentsPartIII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:189: EllipticCurveEnvironmentsPartIII §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:189: EllipticCurveEnvironmentsPartIII §2.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:189: EllipticCurveTorsorPoints §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:189: EllipticCurveTorsorPoints §2.5: no roadmap has that name
```

```
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:189: LocalDifferentsThroughEmbeddingsPartIII §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:213: EllipticCurveEnvironmentsPartII §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:236: EllipticCurveEnvironmentsPartII §2.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:236: EllipticCurveEnvironmentsPartII §4.14: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:261: EllipticCurveTorsorPoints §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:261: EllipticCurveTorsorPoints §3.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:261: LocalDifferentsThroughEmbeddingsPartIII §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:282: EllipticCurveEnvironmentsPartII §4.14: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:282: EllipticCurveTorsorPoints §2.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:282: LocalDifferentsThroughEmbeddingsPartIII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:282: LocalDifferentsThroughEmbeddingsPartIII §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:305: EllipticCurveTorsorPoints §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:305: EllipticCurveTorsorPoints §3.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:305: EllipticCurveTorsorPoints §3.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:305: LocalDifferentsThroughEmbeddingsPartIII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:305: LocalDifferentsThroughEmbeddingsPartIII §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:305: SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:346: EllipticCurveEnvironmentsPartII §2.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:346: EllipticCurveEnvironmentsPartII §4.14: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:346: EllipticCurveEnvironmentsPartIII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:346: EllipticCurveEnvironmentsPartIII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:346: EllipticCurveTorsorPoints §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:346: EllipticCurveTorsorPoints §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:346: LocalDifferentsThroughEmbeddingsPartIII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPointsPartIII/README.md:346: LocalDifferentsThroughEmbeddingsPartIII §1.6: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); LocalDifferentsThroughEmbeddings (#9539 at 233d19e)
sections: 53 finding(s) against 3fe6229f85dd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There are no UPWARD or CYCLE diagnostics. The 53 unresolved citations comprise 19 to EllipticCurveEnvironmentsPartII, 16 to EllipticCurveTorsorPoints, 10 to LocalDifferentsThroughEmbeddingsPartIII, seven to EllipticCurveEnvironmentsPartIII and one to SmallSectionsOnAmbientAbelianVarietiesPartIII. They are the remaining supplier-availability limitation of the settled earlier finding. The command does not certify these contracts; this report does not treat them as verified or make acceptance conditional on them. No new absent-owner claim is inferred from a missing design file.

### Headline statements and downstream use

The three headline statements are the total height of zeros (2.4(c)), small spanning sections over a split field (2.9(c)), and the root-discriminant bound from sections (2.10(b)), as named in the Summary and in the filed scope. Their quantifier order and constants were compared with Height.sum_height_le, Small.smallSpan_of_split_field and Discriminant.section_discr. The README retains the finite-Ш end goal with named inputs and the intermediate elliptic programme; it does not assert that this roadmap alone proves finiteness.

Downstream use: total height of zeros, six clauses: nonzero split section and its distinct zeros → 2.2(b); canonical local value → 2.1(c); algebraic equivariance → 2.4(a) and LocalDifferentsThroughEmbeddingsPartIII §1.5; field-finite majorant and adelic sum → LocalDifferentsThroughEmbeddings §§4.11–4.12; point height → EllipticCurveTorsorPoints §2.4; no-error inequality → 2.4(c). The algebraic-equivariance and height suppliers remain unavailable as designs, although the source declarations and the local route were read.

Downstream use: small spanning sections, seven clauses: model, nonzero m and twist killed by m → 2.9(c) and EllipticCurveTorsorPoints §3.6; K containing the torsion and a chosen twist-zero → the explicit hypotheses of 2.9(c); rational span with finite/archimedean bounds → 2.9(a); trace descent → 2.8 and LocalDifferentsThroughEmbeddingsPartIII §1.5; adelic cost and small coefficient family → LocalDifferentsThroughEmbeddings §3.8 and LocalDifferentsThroughEmbeddingsPartIII §1.2(b); a model-dependent constant independent of K,m,T,H → 2.9(b); threshold and full span → 2.9(c). Source Small.lean has precisely this dependency on the place-data instance. The Part III coefficient and descent contracts could not be certified against a design.

Downstream use: root discriminant from sections, eight clauses: algebraic point X, its orbit and number field F → EllipticCurveTorsorPoints §§2.2,3.6–3.7; injective twist-equivariant φ → 2.10(b); degree/count threshold → 2.10(b) and 2.6(d); spanning restriction family → 2.10(b); equivariance at X → 2.10(b); relative field span → 2.10(a) citing SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8(a); conversion from metric values to height → 2.1(c) and EllipticCurveTorsorPoints §2.4; discriminant estimate with the displayed constants → 2.10(b), using SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8(b). The unavailable supplier design prevents certification of that last interface; the source specialisation and the general ShaAV orbit declarations agree.

This is a design, with no Suggested.lean under review. Elaboration: not available (this lane does not elaborate). The package-only checks of signatures, captured binders, imports, one-tactic padding and omitted statable headlines are therefore not claimed as passed. No sorry'd data, set_option or algorithmic target occurs in the design. The section proofs use all-world bounds where their conclusions require them; the good-prime hypotheses in elementary local sections and pad grids are explicitly local statements, not restrictions on the height or discriminant headlines.

### Fidelity to the filed text

The following compares the substantive blocks of board issue 42645. Old numerical citations were followed to the same named family text's new numbering where that text was available; unavailable family citations were compared with their filed material, without certifying the unprovided designs. T1/T2 and the status of manuscript-only comparisons are retained. The source's constructed place-data term is not replaced by a new hypothesis on the headlines.

| Filed block, board issue 42645 | Design location | Outcome |
| --- | --- | --- |
| Scope | Summary, scope and ownership, downstream consumers | Reworded; all three Part III headlines retained, no Part IV/V input. |
| What the statuses mean | Conventions and status paragraphs | Reworded; source-proved status and deep-term distinction retained. |
| Notation and conventions | Conventions and supplier contracts | Reworded; same scalar, height, action and adelic normalisations. |
| Owned elsewhere | Scope and supplier contracts | Cited: the same owners; availability limitations above. |
| §1 | 2.1(a)–(c) | Reworded; corrected: C03, the recorded earlier correction restricts pull-back n to n ≥ 1 in place of the filed unrestricted notation. |
| §2 | 2.2 | Reworded; previous repair restores the filed nonzero scalar in the plan. |
| §3 | 2.3 | Reworded; patched values, finite-world equality and paired translation retained. |
| §4 | 2.4; two planned supplier additions | Reworded; exact no-error inequality, translation and divisor-height comparison retained. |
| §5 | 2.5 | Reworded; basis, conjugation, monomial cost and clearing retained. |
| §6 | 2.6; plan target 2.6 | README reworded faithfully; plan (b) omits P ∉ s: R01. |
| §7 | 2.7 | Reworded; strict radius, probes, nonempty family and uniqueness retained. |
| §8 | 2.8 | Reworded; general equivariant descent cited at LocalDifferentsThroughEmbeddingsPartIII §1.5, specialisation retained. |
| §9 | 2.9 | Reworded; same constant, split-field condition and uniform threshold. R02 concerns an added Check. |
| §10 | 2.10 | Reworded; general orbit span and discriminant cited at SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8, elliptic estimate retained. |
| §11 | 3.11 | Reworded; same scaling, grids and pad-isometry statements; general isometry cited at LocalDifferentsThroughEmbeddingsPartIII §1.1. |
| §12 | Manuscript comparisons following 2.4 and 2.10 | Moved; abelian-versus-elliptic scope and differing proof routes retained. |
| Why it matters for the library | Summary and downstream consumers | Reworded; finite-Ш end goal with named inputs retained. |
| Known sources | References and sources.toml | Reworded; original works retained; Chambert-Loir–Thuillier added for the general intersection comparison. |

Filed text: 18 sections compared; departures: R01 (plan only).

### Wording, arrangement, research and scope

Sixteen passages were compared with their source text: the eleven sampled sections, four manuscript comparisons, and the general divisor-height comparison. No copied sentence, proof-plan wording, table, figure or list of exercises was identified. Formulae, necessary hypotheses and standard mathematical names were distinguished from expressive wording. The plan's construction depends on the mathematics: factorisation feeds balance and height; eigen-sections and descent feed small span; product evaluation feeds the discriminant estimate; distribution feeds the pad grid argument. These explicit dependencies account for the corresponding shared order with the formal files. The manuscript's contents at printed pp. 14–15 do not map chapter by chapter to these two layers.

Source independence: 16 passages compared with 3 sources; no expressive reuse identified. Largest share OAI26lib, 14 of 21 explicit keyed source citations before References (OAI26TSF six, Chambert-Loir–Thuillier one). Contents compared with OAI26TSF and the OAI26lib file grouping: the two mathematical layers are not a reproduction of the manuscript's contents; the section order shared with formal files is supported by the stated dependencies.

Research link: The height, small-span and discriminant targets support the arithmetic-geometric Tate–Shafarevich programme of OpenAI (2026), as the README and OAI26TSF §2.2 explain. The divisor-height comparison uses Chambert-Loir–Thuillier (2009), Théorème 1.4, connecting the local section bounds to adelic intersection theory.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal collection's unrefereed status and research fit here. Its declarations carry all three headlines and central notions. The field is arithmetic geometry; the intersection comparison is Chambert-Loir–Thuillier, Annales de l'Institut Fourier 59 (2009). Pinned elliptic Riemann–Roch and theta spaces give concrete library contact.

## Beyond the filed text

The design adds the native Riemann–Roch comparison 2.1(d), explicit Checks and explanatory normalisation details, and the Chambert-Loir–Thuillier citation supporting the general intersection comparison. The two planned supplier additions themselves were already requested in the filed §4. R02 and R03 concern added explanatory material; no finding requires removing a filed theorem or changing a filed status.

## Not verifiable

- The current design contracts of EllipticCurveEnvironmentsPartII, EllipticCurveEnvironmentsPartIII, EllipticCurveTorsorPoints, LocalDifferentsThroughEmbeddingsPartIII and SmallSectionsOnAmbientAbelianVarietiesPartIII could not be opened in the supplied inventories. Filed/triage material is not a substitute for those contracts. This is the settled sequencing limitation, not a newly established drift finding.
- No Lean elaboration or source-development build was run: not available (this lane does not elaborate). Source signatures and the relevant proof text were read; no import-closure verification is claimed.
- Ownership searches cover the supplied indexed heads, main and available board packages, not unlisted private work. No source text required by the sample was inaccessible, and no additional reference request is pending.
- The source authorship available here is OpenAI's attribution; no identification of the other operator with a source author was supplied, so no personal-authorship match is asserted.

Automatic checks set aside as false positives: none. The 53 UNRESOLVED diagnostics are genuine availability limitations treated under the settled earlier sequencing decision.

## Source issues

- none

## For the human reviewers

- Five family designs remain unavailable; the 53 unresolved citations are recorded above. The earlier repair treated their availability as sequencing outside this package. This report does not certify those interfaces from the filed texts.
- OAI26lib's manifest records Apache-2.0; the sampled source files carry no individual copyright line. No Lean code was copied into this design. The repository-level licence and attribution remain for human assessment.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "681e4c19f73883956d724909cd5758b2bcef0a2f", "job": "REV-DESIGN-EllipticCurveTorsorPointsPartIII~5", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
