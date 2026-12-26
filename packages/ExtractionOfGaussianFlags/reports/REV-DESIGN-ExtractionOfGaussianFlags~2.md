<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46346#issuecomment-8092434251 -->
Review (codex) of 6525901

Verdict: needs_changes

**Source independence:** 19 passages compared with 3 sources; no copied expression found. Largest share OAI26lib, 14 of 25 source-labelled locator references within the layers (excluding its unlocated naming comparison and bibliography repetitions). OAI26lib's file arrangement and OAI26TSF §13 contents compared: independent, with the mathematical dependency order retained.

**Research link:** OpenAI (2026), OAI26TSF §13, relates Gaussian extraction and joint interval witnesses to the Tate–Shafarevich finiteness programme; OAI26BSD Definition 3.63 uses the related ray certificate. The roadmap's formal variants are carried by OAI26lib Solver/Main and Score/Music. This connection is supported by those texts and the README's stated consumer chain.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection”, covers the publication, personal-mathematics and importance tests here. All three headlines are carried by OAI26lib at 25d68c0. The field is mathematics: Gaussian probability, ordered dimension and flag geometry; the lowest inputs connect to pinned Gaussian moments and finite sums.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Reversing the scalar compositions with the displayed indices still gives g·f, not f·g.

   The negative control in the Check of 1.1, line 83 of `packages/ExtractionOfGaussianFlags/design/README.md`, incorrectly tells the reader that exchanging the order of the scalar compositions reverses the matrix product. For the displayed matrices, summing f(j,i)∘g(k,j) gives `[[0,0],[0,1]]`: each scalar product f(j,i)g(k,j) equals g(k,j)f(j,i). The correct product g·f has precisely this value; f·g is `[[1,0],[0,0]]`. Thus the composition theorem in 1.1(b) is correct, but the last assertion of its Check is false. The first review's matrix row did not compute the expression actually printed and is superseded by this computation.

   Change just the last expression to summing **entry(f)(k,j)∘entry(g)(j,i)**. That expression gives `[[1,0],[0,0]]` on the same example and supplies the intended negative control. The plan's shorter Check in `packages/ExtractionOfGaussianFlags/design/plan.json`, line 93, already compares the two full products correctly and needs no change for this finding.

2. **F02** (P2) The residue-sum formula for repetitions requires every repetition count to be G-moderate.

   The final equality of 1.1(c), README line 70, is stated for internal k and legal f without carrying the moderateness condition into that equality. The earlier conditional sentence proves smallness *when* all k(i) are moderate; it does not assume that condition for the remaining statements. The plan makes the distinction explicit: line 25 restricts the condition to “the smallness of Reps(k)”, while its API statement at line 71 gives the residue-sum equality without it. In OAI26lib, `RankCircuits/Harp/Arity.lean`, sum_reps, extraction lines 109–113, the equality has the explicit hypothesis `m : ∀ i, G.Mod (k i)` and installs small_reps from it. HyperfiniteLengthCategoriesPartII §4.12(b), `packages/HyperfiniteLengthCategoriesPartII/design/README.md`, line 1317, defines the whole-type residue sum only over a small type.

   For a witness, take G = ⊥, I a singleton, k(*) = idx, and f(*) = 1. At this scale moderate means finite (HyperfiniteLengthCategoriesPartII §1.2, its least-scale Check), whereas idx exceeds every standard natural number (HyperfiniteLengthCategories §3.6(e)). The repetition type has cardinality idx and is not small. Its asserted whole-type residue sum is therefore outside the supplier's domain, although the right-hand side is 0 since res sends nonmoderate values to 0 (§2.6(b)). The unrestricted hyperfinite identity still reads idx = idx and must remain unrestricted. Insert “If every k(i) is G-moderate” before the residue-sum equality, and carry that qualification into the plan's hypothesis and API statement. For k(*) = 3 and f(*) = 2 the repaired formula reads 6 = 3·2; the infinite-count witness is excluded. The same omission occurs in the filed text, §1(c), board issue 42163: this is a mathematical correction to record as `corrected: R02`, not a finding that the design departed from its specification.

**Summary.** Both blocking findings of the first review are repaired. Two local P2 findings remain: the matrix-order Check computes the wrong expression, and the residue-sum formula for repetitions omits the moderateness hypothesis required by its source and supplier. The 14 sampled targets, their sources, the supplier order and the filed statements were reviewed; there are no new small corrections or format notes.

## Verified sound

### Earlier review and repair

The earlier findings were checked first, against the repaired text and the actual suppliers. Neither is re-raised.

| Earlier remark | Repaired passage and verification | Status |
| --- | --- | --- |
| F01: missing carriers and supplier citations | README line 30 now says “Internal types and maps … are those of HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8 and 4.9–4.12” and “Signatures, length categories at G with a signature … are those of HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 2.7, 3.9, 3.12–3.14 and 4.15–4.17”. The corresponding entries occur in the layer dependencies, scope, contracts and plan. Opened HLC §2.4 and PartIII §§1.2, 2.4: these define precisely the carriers used. | repaired |
| F02: extraction headline omitted strictness and depth | The Summary, line 9, now has “with ledgerD ≤ G < H” and “an object depth complete at iterCap”. BaseSpec.lean, Equipped, requires the same inequalities and depth. The identity vertical arrow with G = H is excluded from the repaired headline. | repaired |
| C01: number of copies | The comparison of 2.3, line 157, now says “for each number of copies from one through e_0.1”, matching the range in OAI26TSF Theorem 13.5. | repaired |
| C02: two biproduct names reversed | Line 85 assigns matrix_components to entry(matrix m) = m and components_matrix to matrix(entry f) = f. Opened Mathlib's two declarations at lines 976 and 980. | repaired |
| C03: levelwise comparison locator | The route of 3.10(c), line 349, now cites HyperfiniteLengthCategoriesPartIV §2.5(f); that clause is the levelwise inequality. | repaired |
| C04: item number | The route of 1.1(d), line 74, now says “the fifth item”, which is the bijection-induced isomorphism. | repaired |
| C05: missing layer dependencies | Layer 3's dependencies, line 455, include PartII §4.11 for 3.12 and §5.14 for 3.13–3.14. The cited clauses provide commuting residue integrals and the scale comparisons respectively. | repaired |
| C06: omitted downstream proof locators | Lines 198, 277, 289 and 459–463 restore the family locators: PartII §7(b), §11, §26(c); PartIII §17(c); PartIV §19(b), §20; PartVI §16(c), §17. These remain references to later proofs, not prerequisites for defining their statements here. | repaired |
| N01–N05 | “The filing” was removed; the supplier references remain explicitly resolved by each layer's Dependencies; auxiliary scalar/cell/key controls were removed from the Lean plan; the two StochasticOrders additions have distinct expected ids; Example 13.7 is credited at 2.3 and in the manifest. | resolved; the retained dependency presentation is not a defect |

The changes to the Summary, conventions, proof routes, dependency lists and contracts were reviewed directly. The old patterns were also searched for outside the changed passages: no other missing strictness or depth condition was found. The new R01 is not a rejection of the repaired biproduct names; those names are now correct.

### Source verification

All 14 seeded targets were checked. No locator was marked unverified by the author. All three manifest works were readable from the supplied legal cache; no new source or manifest change was needed. OAI26lib was read at commit 25d68c0, with ER = `EllipticRank`, RC = `RankCircuits`, X = `EllipticRank/XTR`, and M = `EllipticRank/XTR/Music`, below `lean/OAI/NumberTheory`.

| Target | Source opened at its locator | Hypotheses and conclusion verified |
| --- | --- | --- |
| 1.1 | ER/HX/Matrix.lean, pow through entry_comp_block; ER/HX/Biprod.lean, fork and the seven power isomorphisms; RC/Harp/Arity.lean, UnionObj, Reps, small_reps, hsum_reps, sum_reps | Small index types and legality; element evaluation additionally needs smallness at the element's precision. Composition indices agree. The repetition residue sum needs R02. |
| 1.2 | RC/Leaf/Normal.lean, owe, tail, tail_le, tail_lip, tail_scale, tail_exp; NormalResidue.lean, val_rtail, res_tail, htail_ui, rtail_ui | Square root, signs, nonnegative scaling, moderate arguments for residue compatibility, and b > 0 with an infinite a/b in the decay theorem agree. The added real formulas are derived from the pinned Gaussian moments. |
| 2.3 | X/Vertical.lean, Band, Tight, Vertical, Window, Live | G-tiny negative part, submodularity, legal lifts of families, D ≤ G ≤ H, positive unit and the width D(b.lo,a.hi) agree. Sublattice closure follows from submodularity and the two-sided tiny bounds. |
| 2.4 | X/BaseSpec.lean, Stack; X/Stack.lean, of_mono, of_epi, proj, mono, epi, refl, iso, sector, power, sectors | Repetitions are small at both ledgerD and G; subquotients and hyperfinite products give the advertised closure statements. |
| 2.5 | X/BaseSpec.lean, Recipient, Equipped; X/Input.lean, NoPort | Strict G < H, iterCap depth, every window, dim O = 1, injectivity of id + id and the clock-size requirements agree. |
| 2.6 | X/Cert.lean, Temp, spin, sigma, Cert; X/Output.lean, Output; X/Sigma.lean and X/Lanes.lean, laneTest | Six certificate clauses, inverse in spin, log 2, menu log-size, positive output dimension and testability of the stated lane type agree. |
| 2.7 | X/FirstSpec.lean, LocStep, Produces, Writes, Carries, Fields; X/Located.lean; X/FlagTransfer.lean; X/Bad.lean; X/Cross.lean, reval_cross, reval_imp | All ten located-cube conditions, distinct cardinality/log-cardinality bounds, n ≤ iterCap, integer radius, factor Q_0, G ≤ H for Fields, and the boundedness hypothesis on g in the implication for integrals agree. |
| 2.8 | ER/Flux/Solver.lean, Solver; X/Main.lean, solver | Universally quantified signatures, NoPort plus Equipped imply Output. Main supplies a closed term composing the first and second halves. This part states the result and leaves its proof in PartVI, as filed. |
| 2.9 | ER/Flux/Template.lean, Template; ER/Desk/Concert.lean, Concert, Book; ER/Desk/Score.lean, Forwards, Reads, SheetMusic | Stack and lift fields; precision-moderate concert sizes; all pairwise normalized intersections; dim V ≥ 1, target scale receipt and dim W = 1; receipt ≤ G and a legal selector agree. |
| 3.10 | RC/Flags/Cell.lean; Steps.lean; Round.lean; Mesh.lean | Cells are (left,right]; constant extension at endpoints; nested cuts; a minimizing legal pick; positive n for uniform; a ≤ b and positive d with moderate reciprocal for mesh. The max with 1 handles a = b. |
| 3.11 | M/Grid.lean, grid, count, find, finds, found, test_of_exp, Pad, play, round; M/Write.lean, decode, encode, emit, id_decode, choose, key_emit | Grid and key constants agree. Exact decoding needs legality, grid support and vanishing at play(v) = 0; illegal tables have zero decode. |
| 3.12 | M/Audition.lean, permitted, ideal, hear, report, charge, fine, allowed; M/Stack.lean, put, emit_put, fine_put | Off trials use identity; on trials use covariance/preservation; the charge subtracts dim V even on forbidden trials. Stack subadditivity requires a small product index and legal tables. |
| 3.13 | M/Tune.lean, shake_tail, Close, shake_avg; M/Lift.lean, printed, printed_charge, printed_lift | 0 ≤ Δ ≤ S, both shift bounds, the constants 40 and 80, positive dimension for normalized averages, and Output as the lift input agree. |
| 3.14 | M/Echo.lean, both, portion, priceTag, hear_calc, cross_report; M/Read.lean, Plays, plays_of_fine, toBook, read; X/Music.lean, transcript, reads, sheet_music | Normalized four-corner differences, target scale receipt, penalty threshold, zero sheet at round 0, and selector identity agree. sheet_music has a closed proof term. |

The manuscript comparisons were checked independently of these formal-library locators. OAI26TSF §7.3 begins on printed p. 130; §13 on p. 348; Definitions 13.2 and 13.3 on p. 349; Theorem 13.5 on p. 350 (its conclusion continues on p. 351); Definition 13.6 and Example 13.7 on p. 351; §13.2 and its nine subsections occupy pp. 352–382; Theorem 13.17 starts on p. 383. OAI26BSD Definition 3.63 is on printed p. 87. These numbers were read from the text, not inferred from extraction page markers. In particular, the distinctions between Wasserstein control and squared hinges, bounded packet lists and the formal menu/scale parameters, and joint selection versus the stackable test are preserved. The two manuscripts are comparisons, not evidence for replacing the formal statement by a different theorem.

### Computed adversarial pass

The table records actual values, including the two failures. Finite-dimensional vector-space instances test the algebraic formulas, not the existence theorem's nonstandard hypotheses. Small numerical grids test the floor/clamp arithmetic only; the actual large constants were checked symbolically using (C1)–(C4). The normal values below use φ(1) = 0.2419707245 and Φ̄(1) = 0.1586552539.

| Statement | Instances tried | Values computed on the two sides | Result; change |
| --- | --- | --- | --- |
| Conventions: spin and sew | Three-cycle 1→2→3→1, v = indicator of {1} | spin gives (0,1,0), as does indicator of g({1}); the direct-index alternative gives (0,0,1) | Correct inverse convention; none |
| Conventions: scale order | The displayed fixed indices | 100 < 502900000 < 503000000 < 509999900; receipt lies above every Q_509999999 power and below QS_510000000 | Correct directions of (C1)–(C3); none |
| 1.1(a),(d): powers | Zero index; one index; projection Q²→Q² with kernel dimension 1, two copies | Empty dimension 0 = 0; singleton dimension 2 = 2; kernel of powered projection has dimension 2 = 2·1, range dimension 2 = 2·1; exchanging a 2×3 array twice returns each of its 6 coordinates | Identities and boundary objects agree; none |
| 1.1(b): matrix composition | The two printed 2×2 scalar matrices | g·f = diag(0,1); the printed reversed-entry sum = diag(0,1); f·g = diag(1,0) | Check fails; R01 |
| 1.1(c): repetition sums | k = (2,0,1), a = (3,5,−2); also k = 0 and singleton k = 3, f = 2 | Repeated sum 3+3−2 = 4; weighted sum 2·3+0·5−2 = 4; zero case 0 = 0; singleton 6 = 6 | Correct with moderate counts; none |
| 1.1(c): missing bound | G = ⊥, I singleton, k = idx, f = 1 | Cardinality idx is infinite, versus finite cardinality required for smallness; hyperfinite sums idx = idx; residue RHS 0, LHS outside the supplied whole-type sum domain | R02 |
| 1.2(a),(d): real Gaussian normalization | σ = 1,a = 0; σ = −2,a = 0; σ = 0,a = 2 | 0.398942 ≤ 0.707107 ≤ 1, and 0.707107 ≤ e; owe(−2,0) = 0.797885 and tail² = 2 = (−2)²/2; tail(0,2) = 2 whereas the unrooted moment is 4 | Correct absolute value, square root and bounds; none |
| 1.2(c): decay hypothesis | σ = b > 0, a = b | tail(b,−b)/b = sqrt(2Φ̄(1)−φ(1)) = 0.2744809344, not 0 modulo infinitesimals | Finite a/b does not suffice; existing hypothesis excludes it |
| 1.2(d): scaled exponential bound | σ = 0,a = 0,b = 2; σ = 1,a = 1,b = 1 | 0 ≤ 2; 0.2744809344 ≤ exp(0) = 1 | Correct; none |
| 2.3: identity vertical arrow | Dimension-2 object, diagonal sectors from a line u to the whole space | Coarse width 2−1 = 1; actual D(V,u)/unit = (2−1)/1 = 1; quotient dimension 1 | Correct, with G = H allowed for Vertical only |
| 2.3: wrong endpoint and missing submodularity | pass(a) = a.hi; a = (0,0), b = (0,V); four slack values 0,0,0,1 | Width asks 2 ≤ 0; submodularity asks 0+1 ≤ 0+0 | Both wrong models excluded; none |
| 2.4: subquotients of powers | dim O = 1, three copies, sector dimensions 1≤2; empty power | Sector dimension 2−1 = 1 ≤ 3; empty power gives 0 | Correct closure; none |
| 2.5 and 2.8: NoPort and equipment | Zero object; a line in characteristics 2 and 3; identity vertical arrow | dim 0 = 0 ≠ 1; id+id is 0 with kernel dimension 1 over F₂, but multiplication by 2 with inverse 2 over F₃; G < G is false although G ≤ G is true | Degenerate inputs excluded, repaired Summary agrees; none |
| 2.6(a),(c): Gaussian scale | I = {1,2}, v = (1,0), w = (0,1); singleton; empty I | σ² = 2log2 and σ = 1.177410; singleton σ² = log2 and σ = 0.832555; empty sum σ = 0 | Correct factor; none |
| 2.6(a): nontriviality of law | Positive-dimensional object, zero family, singleton v = 1,w = 0,a = 0 | Left hinge average 0, Gaussian right side log2/2 = 0.3465735903 | Zero family fails the certificate law for these data |
| 2.6(a),(d): empty indices and lane count | Empty I, zero family with nonnegative radius and a moderate at G; n = 2 | σ = 0 and both normalized squared hinges = max(a,0)²; lane cardinality 2^(2·(0+1)) = 4; singleton cardinality 2^(2·(1+1)) = 16 | Empty I does not make the lane type empty; none |
| 2.7(a): step endpoints | i = 100, 509999900, 99; wrong increment | Accepted second indices 102 and 509999902; 99<100 and 101≠100+2 reject the other pairs | Correct; none |
| 2.7(d): apart and bad | Three distinct lines in a plane, c = top or bottom | apart(complementary) = 0+2−2 = 0; apart(same line) = 1+2−1 = 2; bad with top = 0; with bottom = 2−1 = 1 | Complement and incidence directions correct |
| 2.7(c),(d): iteration and identity transfer | n = 0; transfer Y = X, factor 1 | X(i,0) = 0; no t<0 equation; len = 1·len and bad = bad | Boundary and factor consistent; none |
| 2.7(g): boundedness in implication | Weights ε,1; f = (1,0), g = (1/ε,0), at a residue scale retaining these values | Integrals ε·1+1·0 = ε and ε·(1/ε)+1·0 = 1 | Unbounded g breaks the conclusion; the printed bound excludes it |
| 2.9(c): forwarding | Distinct source lines and two equal target lines, both objects of dimension 2 | Individual normalized lengths 1/2 = 1/2; pairwise intersection 0 ≠ 1/2 | Individual lengths do not suffice; pairwise clause excludes this map |
| 2.9(a),(e): template and test | Empty stack; read input dim V = 100, dim W = 1 | Empty penalty 0 = empty sum 0; allowed input penalty is 100/100 = 1; target dimension exactly 1, not 100 | Stack boundary and normalized reading interface agree |
| 3.10(a),(b): cells and endpoint convention | Grain {0,1/2,1}; t = 1/2; singleton grain {2} | Cell masses 1/2+1/2 = 1−0; t=1/2 lies in (0,1/2], not (1/2,1]; singleton has no cells and sum 0 = 2−2 | Correct; none |
| 3.10(b): cross endpoint terms | Constant-1 flag on {0,1}, h(U,V)=dim U, dim object = 1 | Cross = 0·1−1·0+1·1 = 1, its trace; constant-2 on singleton {2} gives 2·1−2·0+0 = 2 | Boundary terms essential and correct |
| 3.10(c): rounding | Constant-0.3 flag, grain {0,0.5,1}, ends pick; constant-1 flag on same grain | First rounds to constant 0, between constants −0.2 and 0.8; second stays constant 1 with cuts 1,1,0 at 0,1,1.1 | Shift bounds and fixed-grid identity agree |
| 3.10(d): mesh arithmetic | (a,b,d) = (0,1,0.3), (0,0.2,0.3), (0,0,0.3) | n = 4, width 1/4, 5 points ≤ 16/3; n = 1, width 1/5, 2 points ≤ 8/3; n = 1, no cell, 1 point ≤ 2 | Correct; removing max with 1 would give n = 0 in the last case |
| 3.11(a): actual grid | R = certRadius, Q = Q_508500000 | Top −R+2RQ/Q = R; middle −R+RQ/Q = 0 | Normalization correct |
| 3.11(b): floor/clamp arithmetic | Arithmetic model limit=2, step=1/4,count=16; x=1/3,0,±1,−3 | find(1/3)=9, note=1/4, error=1/12≤1/4; keys 8,12,4 give 0,1,−1 exactly; x=−3 clamps to key 0,note=−2,error=1 | Correct; approximation is not claimed outside the interior moderate regime |
| 3.11(c): decoding control | Sheet at play(v)=0 is constant 1; illegal table | decode∘encode is zero at this v: cut at 1/2 changes from top to bottom; illegal decode is zero by definition | Vanishing/legality conditions matter; none |
| 3.12(a): permitted trials and queue | I of size 2, m={id}; nonidentity swap | off/id permitted; off/swap false; on/sew(swap),spin(swap,w),w true; queue size 2 ≤ 5 ≤ 2e⁴ = 109.196300 | Correct; none |
| 3.12(b): subadditivity | Two dimension-1 factors, permitted defects 1 and −1; price p>0 | Stacked charge p·abs(0)−2 = −2 ≤ (p−1)+(p−1)=2p−2; forbidden trial gives −2 = −1−1; empty product 0=0 | Correct sign and empty boundary; none |
| 3.13(a): perturbation | S=Δ=μ=1; X=1,Y=−1,X′=2,Y′=−2,a=1,b=2; also Δ=0 | Squared hinges 9 and 36, difference 27≤40; at Δ=0 difference 0≤0 | Constants and directions correct |
| 3.13(c),(d): printed lift | Exact ideal match on a dimension-2 object | defect=0, charge=p·0−2=−2≤0; forbidden trial also −2 | Subtracting dimension is essential; none |
| 3.14(a),(b): four-corner reading | Dimension 1, X=const₁,Y=const₀,c=−1/2 | Single nonzero portion=1; weighted off sum=(1−1/2)²=1/4=hinge²; on sum=1=distance²; other tiles 0 | Correct signs, normalization and bit roles |
| 3.14(c)–(e): stackable threshold | dim V=100, fine≤1, price p | p·abs(defect)−100≤1 gives p·abs(defect)≤101, hence abs(defect)/100≤1.01/p | Matches reading route and precision-tiny bound; none |
| Planned hinge addition | Rademacher X, p=1,2; constant X=2,σ=1,a=−1 | h₁=1/2≤h₂=1/√2; for constant X, h_p=1 and norm bound 1≤2+1; positive scaling by 2 gives 2, unrooted square gives 4 | General statement and root convention correct |
| Planned stop-loss addition | Normal versus Rademacher at t=0,1; μ=δ₂,n=2,t=1 | Degree-2 transforms both 1/2 at 0; at 1: 0.0753397833 versus 0; derivative for δ₂ is −2=−2·Φ₁(1) | Every threshold and moment hypotheses retained; none |

The ordinary identities also give the source/target checks: eval and single in 1.1 run in opposite directions; pass runs from actual sectors to coarse subobjects; window objects stay in the actual category; forwarding runs to receipt; and sel returns an emit index, not an arbitrary subobject. No unbound operation, conclusion-as-hypothesis or arbitrary-data substitute was found in the headline statements. The two new findings are the exceptions to the otherwise successful computations above.

### Suppliers, ownership and pins

The plan's library revisions agree with the actual pins: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following declarations were opened, including their hypotheses, rather than accepted from name matching:

| Pinned file | Declarations and lines | Use checked |
| --- | --- | --- |
| `Mathlib/Probability/Distributions/Gaussian/Real.lean` | gaussianReal 222; gaussianReal_map_neg 360; mgf_gaussianReal 492; integral_id_gaussianReal 537; variance_id_gaussianReal 572; memLp_id_gaussianReal 577 | Variance parameter is nonnegative; zero variance is a Dirac measure; standard variance is 1; symmetry, integrability and MGF have the claimed normalizations. |
| `Mathlib/MeasureTheory/Function/LpSeminorm/TriangleInequality.lean` | MeasureTheory.eLpNorm_add_le 57 | Minkowski needs 1≤p. |
| `Mathlib/MeasureTheory/Function/LpSeminorm/CompareExp.lean` | MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le 118 | Monotonicity needs a probability measure. |
| `Mathlib/Analysis/Complex/Exponential.lean` | Real.add_one_le_exp 659 | x+1≤exp x for every real x; sufficient for the scaled exponential route. |
| `Mathlib/Data/Fintype/BigOperators.lean`; `Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean` | Fintype.sum_sum_type, generated by to_additive at 267–269; Finset.sum_sigma, generated at 33–38 | Ordinary finite sum identities, transferred rather than redeveloped. |
| `Mathlib/Data/Fintype/Lattice.lean` | Finite.exists_max 54 | Requires a finite nonempty type. The σ=0 alternative in 2.6(c) handles empty I. |
| `Mathlib/CategoryTheory/Limits/Shapes/Biproducts.lean` | biproduct.matrix 957; components 972; matrix_components 976; components_matrix 980 | Finite index types and finite biproducts. Mathlib indexes the input first; the roadmap explicitly uses output rows first. It compares the calculus without importing an ordinary finite index where a hyperfinite one is needed. |
| `TauCeti/Probability/Distributions/Gaussian/Moments.lean` | TauCeti.Probability.integral_abs_sub_pow_gaussianReal 100; integral_abs_gaussianReal 108 | Absolute Gaussian moments are already provided and are cited. |
| `TauCeti/MeasureTheory/Integral/LayerCake.lean` | MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi 1064 | Assumes integrability of the hinge; finite first moments in the planned addition supply it. |

Searches by object in the pinned probability/integration files, the roadmaps on main, open roadmap heads and board designs found no existing owner of the ray certificate, template/read test or general higher-degree determination theorem. Tau Ceti's hinge layer-cake and transport results concern different statements and are not re-planned. HyperfiniteLengthCategoriesPartIII owns general products, block maps and their laws; 1.1 uses those laws for constant powers and the matrix correspondence and gives the exact supplier citations in its route.

The supplier clauses used by the design were resolved as follows. For board designs the file is `packages/<name>/design/README.md`; for main and open roadmaps it is `TauCetiRoadmap/<name>/README.md`.

| Supplier and sections read | Provider and conclusion relevant here |
| --- | --- |
| HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8, 4.9–4.12 | Internal types, transfer, arithmetic, testable types, legal families and selection. §2.4 begins at line 159; §4.12 at line 475. |
| HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.10–4.12, 5.14 | Scale inequalities and residue arithmetic, uniform legal bounds, slim measures and sums, constants. §2.6, line 883, makes val an ordered field inclusion, not an arbitrary choice of representatives. §4.12, line 1304, restricts residue sums as used in R02. |
| HyperfiniteLengthCategoriesPartIII §§1.1, 1.2, 2.4, 2.7, 2.22, 3.9, 3.12–3.14, 4.15–4.17 | Signatures and carriers; the algebraic examples; leakage and maps; quotient and product laws. §§4.15–4.17 begin at lines 580, 615, 644 and cover the product/image/sum arguments, with legality and smallness. |
| HyperfiniteLengthCategoriesPartIV §§1.1–1.4, 2.5–2.7, 3.8–3.10 | Grain and flag definitions, shifts, integrals, cross, pairing and joint frames. §2.5(f), line 189 onward, is the levelwise comparison; §3.9 is the joint-frame provider. |
| HyperfiniteLengthCategoriesPartVI §§1.1, 1.2, 2.5, 2.7, 3.8–3.10, 4.11–4.14 | Arenas and fine points, squared hinges, products, integral flags, lanes and sectors. §4.14, line 527, supplies through and its dimension formula. Its §3.8 is the distinct meaning of “receipt” mentioned in the conventions. |
| SamplingFromExpandingNets §§1.1, 1.6 | Open pull request 9158, head 095dbb5: clocks, bit-size bounds, nets and ports. These are consumed unchanged. |
| GlobalAndLocalRegisters §4.11 | Open pull request 9167, head e7d3cee: programs and depth completeness at a specified internal depth. Equipment uses iterCap, not unspecified completeness. |
| MetricPoincareInequalities §1.1(a) | Poincaré constant of a kernel, used for comparison only; no expansion theorem is imported from it. |
| StandardDistributions §1.10 and Layer 1 | Main, §1.10 line 741: Gaussian moments; Layer 1 ends with §1.12, line 810. The proposed §1.13 is the general L^p hinge statement, explicitly planned in the README and plan. |
| StochasticOrders §4.1 and Layer 4; MeansMajorizationAndDiscreteInequalities §6.1 | Main, lines 404 and 862 respectively: degree-one stop-loss characterization and determination. StochasticOrders Layer 4 ends with §4.5, line 533; §4.6 is the earlier planned addition of HyperfiniteLengthCategoriesPartVI, and §4.7 is this design's higher-degree addition. |

Both planned additions are in the appropriate layer of an existing main roadmap. The hinge statement assumes a probability space, finite p-th moment, 1≤p<∞, and an additional exponential moment for the exponential bound; it is not restricted to Gaussians. The law-determination statement assumes an integer n≥1 and finite n-th moments and descends by dominated differentiation to the existing degree-one theorem. They are plans at this stage, not missing delivered units. No supplier has been edited.

The closest open roadmaps' scopes were opened at their given heads: SamplingFromExpandingNets, pull request 9158; SamplingFromExpandingNetsPartII, 9109; RestrictionSpacesOfStations, 9131; GlobalAndLocalRegisters, 9167; RestrictionSpacesOfStationsPartIII, 9112. The first two own clocks, expansion and sampling; the station roadmaps own row-height, clearing, restriction-space and synchronization constructions; GlobalAndLocalRegisters owns lattice programs and depth completeness. Their uses of “grid”, “stack” or “table” do not define this roadmap's Gaussian certificate or reading predicate. No second copy on main, dropped cited id, conflicting head, duplicated owner or revision-only dependency was found. The two lists for closest roadmaps on main and by results/headings were empty.

Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, RestrictionSpacesOfStations, GlobalAndLocalRegisters, RestrictionSpacesOfStationsPartIII; shared clocks/nets/ports belong to SamplingFromExpandingNets §§1.1, 1.6, depth completeness to GlobalAndLocalRegisters §4.11, and the shared internal/length-category/flag carriers to HyperfiniteLengthCategories and its cited Parts. No shared new object has two owners.

The dependency command returned:

```text
candidate: ExtractionOfGaussianFlags is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 151 roadmaps, 787 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every Needs line and its layer's expanded supplier list was read. There is no UPWARD or CYCLE result. The later-part proof references of 2.8 do not add an upward proof prerequisite: this part defines Solver, while PartVI proves it. No route-specific replacement of the general length-category statements, computational algorithm, sorry'd data, set_option or private machine path was found in the design.

### Headline statements and downstream use

The README's three headlines are extraction (2.8), stackable reading (2.9(e), 3.14(e)), and the Gaussian hinge bounds (1.2). Extraction and stackable reading need the planned hyperfinite length-category/flag carriers; these do not exist at the pins. The real hinge headline is statable using gaussianReal and real definitions of owe and tail. README line 52 plans exactly this distinction and promises to name the other headlines and missing carriers in the module docstring. There is no Suggested.lean in this design: there are no sorried theorems, declaration binders or imports on which to run a one-tactic, #check or elaboration probe. The planned Gaussian bounds are not mere restatements of a definition or existing one-line Gaussian-moment theorem.

Downstream use: extraction theorem, 8 clauses: scales and arbitrary signatures → HLCPartII §1.2 and HLCPartIII §§1.2, 2.4; O and recipient P → 2.5(a); dim O=1 and injective doubling → 2.5(c); clock and failed port → SamplingFromExpandingNets §§1.1, 1.6 through 2.5(c); ledgerD≤G<H → 2.5(b); every doubly-small power and vertical arrow → 1.1, 2.3, 2.5(b); iterCap depth and all windows satisfying P → GlobalAndLocalRegisters §4.11 and 2.3(c), 2.5(b); every permitted I/menu has positive-dimensional P-output with all certificate cuts ok → 2.6(a),(b). The proof is assigned to PartVI, not silently required in this part.

Downstream use: stackable test, 8 clauses: receipt≤G and arbitrary C → 2.9(e), HLCPartIII §§1.2, 2.4; concert sizes → 2.9(b); template's legal emits and penalty → 2.9(a), 3.11(c), 3.12(a); stack law → 3.12(b); lift from Output → 3.13(d); dim V≥1 and penalty≤dim V/100 → 2.9(d), 3.14(c); target category at receipt with dim W=1 and forwarded intersections → 2.9(c),(d), 3.14(b),(d); book and legal cut-selector → 2.6(a), 2.9(b), 3.14(c)–(e). All six certificate clauses have their own permitted trials in 3.12–3.14.

Downstream use: Gaussian hinge bounds, 6 clauses: standard Gaussian and finite moments → pinned gaussianReal, memLp_id_gaussianReal and the cited moments; rooted hinge definitions → 1.2; bounds, Lipschitz estimate and positive homogeneity → planned StandardDistributions §1.13 and 1.2(a); exponential bound → the Gaussian MGF in that addition; scaling by b>0 → 1.2(d); transferred infinitesimal decay and residue compatibility → HLC §2.5, HLCPartII §§1.1, 1.2, 2.6, 2.7 and 1.2(b),(c). The planned addition is a provider, not a condition on acceptance.

### Filed specification

Compared all 14 numbered sections of the filed text, board issue 42163, plus its scope, statuses, conventions, constants, motivation and source fields. The filed short section numbers are preserved through the explicit k.N numbering convention. Formal-library statuses remain “proved in the collection's Lean development”; 2.8 remains stated here with its proof in PartVI; the joint-selection comparison is not substituted for the stackable theorem.

| Filed section, board issue 42163 | Design location | Result |
| --- | --- | --- |
| §1 | 1.1 | reworded; all four clauses carried, including the omission reported as R02 |
| §2 | 1.2; StandardDistributions contract | reworded; addition remains with its owner and generality; 1.2(d) is extra |
| §3 | 2.3 | reworded; the new sublattice consequence does not replace a filed clause |
| §4 | 2.4 | reworded; injection, quotient, sector and product closures retained |
| §5 | 2.5 | reworded; both definitions and all hypotheses retained |
| §6 | 2.6; StochasticOrders contract | reworded; all six certificate conditions, Output, σ bounds and lane testability retained |
| §7 | 2.7 | reworded; clauses (a)–(g), constants and quantifier order retained |
| §8 | 2.8 | same theorem and status; later proof locators restored |
| §9 | 2.9 | reworded; stack/lift, forwarding, reading and headline retained |
| §10 | 3.10 | reworded; four clauses retained; the erroneous clause-letter pointer is corrected to the existing owner §2.5(f) |
| §11 | 3.11 | reworded; actual grid/key constants and exceptional decode cases retained |
| §12 | 3.12 | reworded; penalty and product subadditivity retained |
| §13 | 3.13 | reworded; constants 40,80 and all four clauses retained |
| §14 | 3.14 | reworded; all five clauses and the proved headline retained |

Filed text: 14 sections compared; departures: none.

### Source independence and scope

I compared the wording of the 14 target statements and five additional passages: the matrix comparison in 1.1, identity-arrow comparison in 2.3, manuscript/formal hypotheses in 2.5, ray-certificate comparison in 2.6, and joint-selection comparison in 2.9. The source code supplies mathematical fields and formulas; the README supplies its own prose and proof explanations. No copied prose, table, figure or exercise collection was found. Source definitions are not copied as Lean declarations in this design.

OAI26lib is a family of formal files, not a book with a table of contents. Its file arrangement and the manuscript's §13 were both compared with the roadmap: the manuscript proceeds through extraction, nine proof subsections and joint selection, while the roadmap builds tools, defines the interfaces and proves the separate stackable test. Layer 2 needs Layer 1's powers and hinges; Layer 3 needs Layer 2's certificates/templates and Layer 1's hinges. Within Layer 3, cells precede transcription, which precedes trials and the lift, which precede reading. These dependencies, printed in the Needs lines, force the substantive order; no source-chapter sequence has been imposed as an independent plan.

Source independence: 19 passages compared with 3 sources; no copied expression found. Largest share OAI26lib, 14 of 25 source-labelled locator references within the layers (excluding its unlocated naming comparison and bibliography repetitions). OAI26lib's file arrangement and OAI26TSF §13 contents compared: independent, with the mathematical dependency order retained.

Research link: OpenAI (2026), OAI26TSF §13, relates Gaussian extraction and joint interval witnesses to the Tate–Shafarevich finiteness programme; OAI26BSD Definition 3.63 uses the related ray certificate. The roadmap's formal variants are carried by OAI26lib Solver/Main and Score/Music. This connection is supported by those texts and the README's stated consumer chain.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection”, covers the publication, personal-mathematics and importance tests here. All three headlines are carried by OAI26lib at 25d68c0. The field is mathematics: Gaussian probability, ordered dimension and flag geometry; the lowest inputs connect to pinned Gaussian moments and finite sums.

## Beyond the filed text

The design adds 1.2(d)'s real Gaussian values and scaled exponential estimate, 2.3(d)'s tight-sublattice consequence, explicit negative controls and worked Checks, expanded supplier and pin citations, the alternative layer-cake route for higher-degree law determination, and the Lean-statement plan. The two general supplier additions themselves were already filed. These additions were reviewed with the rest; R01 concerns an added Check. R02 concerns mathematics already present in the filed text.

## Not verifiable

- Lean elaboration: **not available (this lane does not elaborate)**. No build, #check or one-tactic execution was run. There is no Suggested.lean at the design stage, so no claim is made about compilation, warnings or binder retention.
- The OAI26lib statements and proof terms were inspected as text, not rebuilt with their own environment. “Proved in the collection” is the filed source status supported by the displayed declarations and closed terms, not a claim of independent kernel verification in this review.
- The later ExtractionOfGaussianFlags parts and the VerticalFluxReduction/RestrictionToSynchronizedIntervals consumers are present as filed packages, without completed design files at the reviewed locations. Their role and proof-section numbering were checked against the filed statements and named formal sources; their future implementations and acceptance signatures cannot yet be tested.
- The current pull-request author's identity was not supplied as a review fact, so no fresh author-identity comparison is asserted. The source's named author is OpenAI; the maintainers' scope decision covers this formal collection.

Automatic checks set aside as false positives: the five “no roadmap … on main or in an open pull request” messages for HyperfiniteLengthCategories and Parts II, III, IV, VI are resolved by the board designs actually opened; the missing StochasticOrders §4.7 is this design's declared planned addition, and §4.6 is the earlier declared addition in HyperfiniteLengthCategoriesPartVI. Neither planned section is a missing delivery at design stage. No dependency or section-gate line was set aside.

## Source issues

- none

## For the human reviewers

- Licence: the filed text's source-licence field and the manifest record Apache-2.0 for openai/math. No external Lean declaration is copied into a Suggested.lean here; independent verification of the repository's licence text was outside this source-text review.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "65259018055704d903ccae6e4945681176c01e0d", "job": "REV-DESIGN-ExtractionOfGaussianFlags~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
