<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46671#issuecomment-8099203977 -->
Review (codex) of f074876

Verdict: accepted

**Source independence:** 26 passages compared with 2 sources: the 17 section statement passages, four manuscript comparisons and five further passages (size conventions, the dyadic-lift route, smoothing propagation, moving blocks and the sampling docstring). No copied expressive prose or reused tables, figures, data or exercises was found. Largest share: OAI26lib, 17 of 21 section-level locator/comparison blocks. Its file/import organization and OAI26TSF's contents, printed p. 15, were compared with the package: the two layers follow charge and raw cube, with §§1.2→1.7→1.8 and §§2.9→2.11→2.12→2.13→2.15→2.17 forced by their Needs lines; there is no source chapter arrangement transplanted here.

**Research link:** OpenAI (2026), OAI26lib Current/Power, Current/Charge and Kayak/Raw, supplies the energy and cube constructions in the Gaussian-flag extraction programme. OAI26TSF §13 and Theorem 13.5 connect extraction to its arithmetic finiteness argument. This is supported by the opened sources and the README's named consumer chain.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by” the named formal developments, covers the publication, authorship and fit tests for the unrefereed OpenAI collection here. Power, charge, sampling and raw cube are carried there. The field is metric geometry and length-category mathematics; native finite sampling meets Mathlib directly and the remaining carriers have named earlier owners.

**Summary.** The package is accepted: the earlier blocking restriction on row and column types is repaired, and the corrected power-law Check has the right coefficient. The sampled source statements, computed witnesses, supplier interfaces and Lean signatures support the revised package. There is one small correction concerning a supplier section-number collision, no blocking findings and no format notes.

## C01 — The second addition to CATZeroSpaces §1.4 must receive a new number when it merges.

Two independently valid additions currently have the same prospective identifier. This package's `packages/ExtractionOfGaussianFlagsPartIII/additions.json`, line 2, and `packages/ExtractionOfGaussianFlagsPartIII/additions/catzero-averaged-quadrilateral-commuting-permutations.md`, line 1, assign §1.4 to the commuting-permutation theorem. Pull request #8409, ArithmeticTensorProductFormulaPartV, also adds §1.4 in `TauCetiRoadmap/CATZeroSpaces/README.md`, lines 204–230, for translations of a finite abelian group. Its statement is at lines 206–214; it is a special case of the general permutation inequality, not the same promised generality.

Main's Layer 1 still ends at §1.3, so retaining §1.4 in this package is correct now. The second to merge renumbers its addition and its citations. This carries forward the earlier C01 as a merge-time correction; it does not require changing the package now or making it depend on that revision.

## Verified sound

### Earlier remarks and the repaired passages

- **F01 (also called R01 in the earlier report): repaired.** In `packages/ExtractionOfGaussianFlagsPartIII/README.md`, line 122, the opening is now “Let U and R be internal types with Tape(U, R) testable”. This restores the generality of the filed text, §4 of board issue 42165, and OAI26lib `Current/Flip.lean`, variables at extraction line 34 and energy assumptions at lines 80–116. The new Check at line 140 says “for U = ℕˢ and R empty, or U empty and R = ℕˢ, Tape(U, R) has one element and every energy is 0”. Both cases are computed below. The other occurrence of “internally finite”, in §1.1's definition of air, is required by the filed definition, not a repeated narrowing.
- **C02: repaired.** The Check in §1.7, line 210, now says “W ≤ 4(W + 0.0004W) + 0.12W + 0.0012W = 4.1228W”. Its coefficient is exactly 10307/2500. The other potential estimates, including the added dimension-dependent form, were recomputed and retain their required slack.
- **C01: disposition verified.** The repair correctly left the currently free supplier id unchanged. The remaining merge-time action is recorded above, without reopening it as a blocking finding.

The two changed passages and the new Check received a fresh adversarial pass. The seeded sample comprises 15 numbered sections: §§1.2–1.8, 2.9–2.13 and 2.15–2.17. Those sections were reread against the formal source, including standing variables and hypotheses outside the named declarations. Untouched §§1.1 and 2.14 retain the earlier computed checks; their cardinal and signal calculations were also recomputed here. All 17 numbered sections, their routes, Checks, comparisons and statuses were considered. There were no maintainer notes to adjudicate.

### Source locators and hypotheses

Both manifest sources were available legally in the supplied cache. OAI26lib is the OpenAI formal collection at commit 25d68c071b4859f800ddbe07a3d51f37830104d2; its locators below are paths under `lean/OAI/NumberTheory/EllipticRank/XTR` and declaration names, not page numbers. OAI26TSF is the manuscript edition recorded by the author. No author-marked unverified locator was found, and no manifest entry was rewritten.

| section | source declarations compared | result |
| --- | --- | --- |
| 1.1 | Current/Air: Air, Air.log, pen, Breeze, lift_small; Kit: vertex_size, gen_size, route_size, room; Room: Room; Mask: Draw; Cycle: Toss, Route | The cardinal exponents and both room inequalities agree. Kit uses steps for the package's ℓ. |
| 1.2 | Current/Room: avg_lift, dyad, surj, Room.witness | The dyadic seed lift loses at most a factor 2, giving 50 from the port's 100. Nonemptiness and legal unit flags are retained. |
| 1.3 | Current/Energy: e_via, e_unit, perturb, step_one, variance_via, variance_step; Action: cost_one, cost_nonneg, cost_inv, cost_comp, cost_enflo, cost_sections, cost_shift | Unit dimension is needed for the error coefficient 2 and the bound e ≤ 1. The source's small index, commutation, involution and nonempty averaging hypotheses are present. Clause (f) is separately derived. |
| 1.4 | Current/Flip: ren_column, ren_mul, single_rename, cost_single, cost_flip, cost_mask, cost_all; Grain: grain_mean, flatten, grain_total | The arbitrary internal row and column types now agree with Flip, lines 34 and 80–116; smallness is imposed only where used. |
| 1.5 | Current/Mask: route, peek, wipe, wipe_idem, wipe_step, peek_step, refresh; Cycle: walk_zero, walk_succ, walk_wipe, walk_mean, power_eq | The recursion is right composition. Refresh requires independence of the current draw through truncation. |
| 1.6 | Current/Fall: Trail, install, fall, unfold_trail, lag | The past-dependence clause, n ≤ iterCap for existence, moderation for propagation, and errors 4ε and 2Nε agree. Wide smoothings are an explicit extension. |
| 1.7 | Current/Power: edge_nonneg, power_law | The source requires positive moderate n bounded by iterCap, a room for the powered net, failure of Port and Gossip. The source dimension-one theorem is retained beside the general extension. |
| 1.8 | Current/Split: toss_cost, File, gen, split; Charge: Charge, bills, root_le_ledger, charge | The three mixture weights, variance normalization, price positivity and non-tininess, and all three energy bounds agree. |
| 2.9 | Kayak/Slot: extend, position, slot, relabel; Pad: core_balance, pad_balanced, act, pad_reads, pad_relabel, pad_gate | The mask reads input columns; its complement reads the dummy in the specified slots. The renaming and pure-gate statements retain their restrictions. |
| 2.10 | Kayak/Means: via, compose, cost_via, young, via_soft, gap_nn, gap_step; Initial: cap, flip_link, joint, tariff, pad_compare, pad_file | The soft comparison requires t > 0. Padding costs 2δ plus 8 times the added column count times 2^80 r. The midpoint error generalization is separate. |
| 2.11 | Kayak/Board: short, rounds, span, deck, off, past, bulk, left, rhs, blocks_card; Run: Run, fee, Good, blank, blank_sq, blank_join, play | The two blocks have disjoint reserved intervals. Good includes the charge, reading, past-dependence, initial condition and noisy midpoint step. |
| 2.12 | Kayak/Stable: dust, dust_pos, stability, renamed, gated, nested | The universal condition over U ⊆ past(t), fixed stream, t ≤ rounds and Good hypothesis are present; the constants b+δ, 3δ, 2δ and the nesting bound agree. |
| 2.13 | Kayak/Road: choose, getRoad, road, clear_road, road_step, road_fresh, road_toss, mean_toss; Drift: bill_nn, fresh, drift, pair_from, diam, billAvg, drift_avg | Future roads avoid the past; refreshing a time slot leaves the two needed families fixed. The drift subtracts one quarter of the nonnegative bill. |
| 2.14 | Kayak/Signal: act_cost, all, still, near, loud, signal | Bulk containment and the active singleton conditions agree. The comparison with charge variance supplies a strictly positive signal. |
| 2.15 | Kayak/Shift: Core.shift, apart, shift, Shape, Shape.shift; Spread: cost_move, gap_move, collect, collect_avg | The statement now includes the source's Good hypothesis, time and stream. The permutation fixes the past; rectangle cost is bounded after averaging over lengths. |
| 2.16 | Empirical: standard empirical and residue empirical; Kayak/Freeze: freeze | The standard source probability is finitely supported; the PMF encoding retains this explicitly. The residue theorem has g ≤ G, pointwise g-moderate representatives, moderate reciprocal precision and a nonempty small sample. Freeze normalizes by the product dimension. |
| 2.17 | Kayak/Mix: splice, sp_balanced, Cube, shortRead, compatible, Print, vp, Take, render; Focus: Focus, Focus.pure, Focus.mono, Local, Local.sewFocus, Focus.compatible; Raw: Raw, print_pair, print_signal, print_growth, print_gate, print_perm, as_shape, print_rect, printed, raw | All fields of Print and Raw were compared, including dim W ≥ 1, ledger-moderate dimension, legal unit flags, reading, and the three symmetry/error clauses. The theorem has ledgerD ≤ G, Gossip and NoPort. |

The most consequential source checks were these: `Current/Room.lean`, avg_lift and Room.witness (extraction lines 22–51 and 80–110), has the lift inequality in the direction needed to obtain 50 from 100; `Current/Power.lean`, power_law (lines 27–34), retains the positive moderate time and cap; `Current/Charge.lean`, Charge and charge (lines 20–30 and 50–73), retains all three prices and variance normalization. `Kayak/Spread.lean` opens its energy estimates under Good (lines 25–32), and `Empirical.lean` states the standard and residue sampling results at lines 67–71 and 120–125. `Kayak/Raw.lean`, Raw (lines 27–43) and raw (lines 175–181), carries every raw-cube clause, including positive dimension.

The four manuscript comparisons were checked against printed pages, not extraction page markers: OAI26TSF Theorem 13.5, p. 350; Definition 13.10 and §13.2.2, pp. 354–356; §13.2.3, pp. 356–357; and the opening of §13.2.4, p. 358. They are explicitly comparisons of constructions, not claims that the manuscript proves the exact formal-library signatures. The source's numbered theorem and its different manuscript setting are not substituted for the filed formal statements. No source error was found.

### Computed adversarial witnesses

Here e denotes squared distance, E permutation energy, W the initial variance, N=res(n), and B=res(β). Finite Euclidean tests check algebraic identities and normalizations; they do not purport to instantiate an infinite scale. Scale estimates below use the stated hypothesis that B exceeds every standard positive integer. A failing wrong variant is distinguished from a failing target.

| statement | instances tried | values computed on the two sides | result | change |
| --- | --- | --- | --- | --- |
| 1.1, sizes and room | Vertex, Gen and powered seeds; empty maps | log₂(card Vertex)=2^60 β^1600; seed exponent=(3β^500+1)β^1100; room ratio=2^20/(3+β^-500)>1. cols·chunks=2^60ℓ. card(∅→Bit)=1=2^0; 0!=1=0^0. | Bounds and empty cases agree. | none |
| 1.2, dyadic witness | Three seeds lifted from four points, nonnegative singleton indicator | Original mean=1/3; lifted mean=1/4 or 1/2; original ≤ twice lifted, since 1/3≤1/2 and 1/3≤1. Variance is unchanged by the seed lift. | The loss is at most 2, hence witness constant 50 from 100. | none |
| 1.3(a),(b), one midpoint step | Two flags at 0 and 1; swap | E=1, Var(X)=1/2, Var(Y)=0; 0=1/2−1/2. Comparison with the constant midpoint gives 1/2≤6(1/4)=3/2. | Direction and factor 1/2 correct. | none |
| 1.3(f), 1.6(e), 2.10(c), dimension | Constant-score flags in dimension 4: x=z=0, y=1, w=1/2; dimension 0 | d(y,w)=1 and e(x,y)−e(z,w)=4−1=3. The unit-dimensional allowance 2 fails, while (1+dim V)ε=5 succeeds. Dimension 0 gives all energies 0 and 2√0=0≤1. | The added dimension dependence is substantive; e≤1 remains dimension-one only. | none |
| 1.3(c),(d), addition (ii),(iii) | S₃: transpositions (0 1),(1 2), squared distance on 0,1,2; commuting coordinate flips on a square | Noncommuting case: E(g)=E(h)=2/3, E(gh)=2; ordinary bound 2≤8/3, proposed commuting bound 2≤4/3 fails. Square: E(g)=E(h)=1, E(gh)=2; (ii) 4=4, (iii) 2=2. | Commutation is necessary and present. | none |
| 1.4, restored row/column generality | U=ℕˢ,R=∅; U=∅,R=ℕˢ | In both cases card Tape=1 and E=0. First case (a): 0≤6·0+4·0; second (b): 0≤0 and (c): Var=0=avg E. The first case does not satisfy the small-U hypothesis of (b). | Repaired passage is true at the newly admitted inputs. | F01 repaired |
| 1.4, new finiteness Check | Both types nonempty: cardinalities (3,2) and (1,3) | 64 tapes ≥8 packets ≥3 columns; 8 tapes ≥3 rows. The injections are constant-row inclusion then singleton indicators, and the fixed-column row indicators. | Testability forces both indices internally finite when both are nonempty. | none |
| 1.4, XOR and conjugation | One row and column; empty mask; A=ren(p), B=cflip(i,u) | Var=e/2=(0+e)/2=avg E; empty mask E=0=res(0)b. E(ABA⁻¹)≤2(2E(A)+2E(B))+2E(A)=6E(A)+4E(B). | All coefficients and conventions agree. | none |
| 1.5, right walk and refresh | g₀=(0 1),g₁=(1 2), starting at 2; f(x,j)=1 when x_t=j on a fair bit | Right product sends 2→1→0; left product sends 2→2→1. Without past-dependence, diagonal mean=1 but independent mean=1/2. Beyond the cap entries are j₀ and the walk is fixed. | Right composition and the refresh hypothesis distinguish the intended constructions. | none |
| 1.6, smoothing and lag | Identity seed, two flags 0,1, exact steps | Edge=0, variance remains 1/2. Fall reads 1/2≤1/2+4ε; lag reads 1/2≤2+12Nε. Zero error leaves a stationary family. | No strict decay is incorrectly asserted. | none |
| 1.7, weighted potential and constant-weight Check | u(t)=N+20t; n=1; u=N | 8/21+6/50+12/10000=26363/52500≈0.50215238<1; n=1 gives weights 1,21 and 21T(1)≤2W. Constant weight gives 4(1.0004)+.12+.0012=4.1228>1. Wide-smoothing errors give 84W/10000 and 12W/10000. | Contradiction uses the growing weight; repaired arithmetic correct. | C02 repaired |
| 1.8, mixed generator and charge | Three branches; scale reserve | Weights 1/2+1/4+1/4=1. Flip allowance ratio 20000/2^20=625/32768<1. Renaming and gate reserves reduce respectively to δ^800/C² and δ^400/C with C infinite. | Balance and all three charge bounds have the claimed slack. | none |
| 2.9, padding | Four bit columns; mask {0,2}; σ=(0,2,1,3) in one-line notation | Pad output=(x₀,y₂,x₂,y₃). Among 256 input/dummy pairs, each of 16 outputs has 16 preimages. Full mask returns x; empty mask returns the permuted dummy. A wrong slot omits a dummy coordinate. | Balance, indexing and boundary values agree. | none |
| 2.10, soft and midpoint bounds | All 81 quadruples in {0,1/2,1}; t=1,2,10; x=0,y=1,z=w=0 | 243 soft comparisons hold; last tuple at t=1 gives left 1≤right 2. All 81 midpoint identities are equalities on the line. Alternating (0,1,0,1): Γ=4, midpoint distance 0=1−4/4. | Sign and quarter-factor correct. | none |
| 2.10, padding cost | Empty added mask; one added column | Added-mask term is 0 or 8·2^80r, giving 2δ or 2δ+8·2^80r. | Empty-set convention agrees with the bound. | none |
| 2.11, layout and run | Toy short=2, rounds=2, cols=12 | Offsets 2,6,10; deck {0,1}, first left block {2}, right block {4,5}, final bulk {10,11}. Empty blocks give midpoint of a flag with itself, hence distance 0. | Reserved intervals are disjoint; endpoints have their intended meaning. | none |
| 2.12, stability | t=0; no extra mask; accumulated error at maximal time | Initial comparison bound b≤b+δ. Zero extra columns give nested bound 3δ. Accumulated 4r/B^950 divided by δ=r/B^800 is 4/B^150<1. | Uniform-time estimate has room for the error. | none |
| 2.13, drift | Alternating exact rectangle; numerical scale reserve | Old mean square 1, bill 4, new mean square 0=1−4/4. Error/δ ratio is 4/B+16/B^955<1. | Bill enters with a minus sign and factor 1/4; refresh fixes the past. | none |
| 2.14, signal | Comparison error and singleton lower bound | Error ratio .112<1; (1/100−6/10000)/24=47/120000>1/100000. | Positive signal survives the stated losses. | none |
| 2.15(a), moving overlapping blocks | A={0}, B={1}, L={1}, R={2} | Cycle (0 1 2) maps A→L and B→R, while fixing 3. The union cardinality is 3, not 4. | Pairwise disjointness across source and target is not needed. | none |
| 2.15(b),(c), Good and rectangle errors | Invalid arbitrary Y versus a Good run; C=10 arithmetic | An arbitrary run assigning 1 to one mask and 0 elsewhere gives change D=1, exceeding r/C for r<C; it is excluded by Good. Constant check 2/100+6/10000=.0206<.1; length reserve (1001)²/10^7+6/10^62<1. | The earlier F02 correction remains necessary and present. | none |
| 2.16(c), native finite sampling | b=10, n=10^8; empty I; Bernoulli half-mass on 0,1 | ε=1/(2b²)=1/200; 2nε²=5000>10+log 2. Balanced sample mean .5 equals expectation .5, error 0≤.1; all-ones sample error .5>.1. Empty I has log 0=0 and no function constraints, but PMF support is nonempty; n=0 is excluded. | Two signs and the sample-size exponent suffice; the conclusion is not automatic for every sample. | none |
| 2.16(a),(b), residue sampling and freeze | Four identical sampled flag coordinates | Sum of four squared distances 4, product dimension 4, normalized distance 4/4=1=average. Empty sample would give 0/0, but the chosen sample is nonempty. | Dimension normalization and positivity agree. | none |
| 2.17, Rect and raw cube | All 4096 quadruples of subsets of a three-element deck, indicator-vector flags | Exactly 216 satisfy Rect; all reconstruct with S=a∩d, A=a\d, B=d\a, T=b\A and have gap 0. Alternating a=c={0}, b=d={1} has gap 8 and fails Rect. Gate error 3δ, renaming 4δ, rectangle r/B^38+6δ≤r/B^37. | Rect excludes the false rectangle; every raw error clause has the stated reserve. | none |
| Addition (i)–(v), diagonal/empty product | Singleton, D≡1; D≡0 | For D≡1, quadrilateral 2≤4, E(1)=1>0=empty sum; for D≡0 all sides 0. Inverse energy is unchanged. | The explicit nonempty-list or zero-diagonal alternative is required and present. | none |

The addition's proof is valid over any linearly ordered field: sum the four-point inequality at x,gx,ghx,hx; reindex the four sides and use commutation on the two moved sides. The diagonals give E(gh) and E(hg⁻¹)=E(gh⁻¹). Dividing by the positive cardinality gives (ii), and induction gives (iii). No positivity or zero-diagonal assumption is silently needed for a nonempty product. The real CAT(0) instance follows from the supplier's §1.3.

### Pinned declarations, elaboration and padding

The pins are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The following declarations were opened at those pins. File references in this table are library-relative.

| declaration | pinned file and line | what it supplies / does not supply |
| --- | --- | --- |
| Equiv.Perm.exists_extending_pair | Mathlib/Logic/Equiv/Fintype.lean:156 | Extends two injections with finite domain to a permutation of the codomain; the codomain need not be finite. |
| Nat.card_prod; Nat.card_fun | Mathlib/SetTheory/Cardinal/Finite.lean:230,249 | Product and function cardinalities; the function formula has finite domain. |
| Fintype.card_finset | Mathlib/Data/Fintype/Powerset.lean:29 | Number of subsets, 2^card. |
| Nat.card_perm | Mathlib/Data/Finite/Perm.lean:36 | Permutation cardinality n!. |
| Nat.factorial_le_pow | Mathlib/Data/Nat/Factorial/Basic.lean:183 | n!≤n^n, including n=0. |
| Equiv.sum_comp | Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean:742 | Additive declaration generated from Equiv.prod_comp; finite reindexing. |
| Finset.expect | Mathlib/Algebra/BigOperators/Expect.lean:60 | Inverse cardinality times sum. Empty expectation is 0, not an average of a probability. The addition explicitly excludes an empty S. |
| PMF; PMF.support | Mathlib/Probability/ProbabilityMassFunction/Basic.lean:48,82 | PMF is a nonnegative extended-real function with sum 1; support is function support. Finite support is not part of PMF, so hP is necessary. |
| Real.log | Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:47 | Real logarithm with log 0=0. |
| tsum; tsum_bot; Summable.hasSum; HasSum.tsum_eq; tsum_eq_zero_of_not_summable | Mathlib/Topology/Algebra/InfiniteSum/Defs.lean:144,188,312,336,205 | Generated additive declarations; summation conventions and identities, not sample existence. Finite support makes the expectation an ordinary finite sum here. |
| MeasureTheory.setAverage_eq; integral_average; laverage_mem_openSegment_compl_self | Mathlib/MeasureTheory/Integral/Average.lean:402,504,202 | Average identities and convex decomposition; no simultaneous finite empirical approximation theorem. |
| Real.circleAverage_fun_sum | Mathlib/MeasureTheory/Integral/CircleAverage.lean:370 | Linearity of circle averages, not sampling. |
| sum_div_card_sq_le_sum_sq_div_card | Mathlib/Algebra/Order/Chebyshev.lean:184 | Mean-square inequality, not selection of support points. |
| TauCeti.Probability.uniformOn_injective_le_add_choose_two_div; uniformOn_univ_le_injective_add_choose_two_div | TauCeti/Probability/UniformSampling.lean:420,433 | Comparing with- and without-replacement laws by collision probability; not simultaneous bounded-function approximation for an arbitrary finitely supported PMF. |

Also opened `TauCeti/Topology/MetricSpace/CATZero.lean`, lines 67–74: IsCATZeroSpace extends the geodesic-space predicate on a pseudometric space and imposes CN, without completeness or separation. This is not a carrier for ordered-field-valued hyperfinite flags. The generic four-point inequality already belongs to CATZeroSpaces; the new unit owns only its commuting-permutation average. Searches by object in the pins, main, supplied open roadmaps and board packages found no existing owner of the full sampling signature or the general permutation-average signature. In particular, the listed tsum, average and collision estimates do not select one support sample approximating a finite family.

`lake env lean` on `packages/ExtractionOfGaussianFlagsPartIII/Suggested.lean`, from the pinned content checkout, passed with its one `sorry` warning and no other warnings or errors. A separate copy of the main CATZeroSpaces Suggested file with the two addition declarations inserted at the end of its namespace also passed: 22 `sorry` warnings, of which 20 belong to the existing supplier and two to the addition. Its Tau Ceti object files already existed; no build was needed. Nothing was left running.

The mechanical `#check @name` test was run for all three new declarations. The sampling signature retains finite support, b≥10, the supportwise function bound, log(card I)≤b and b^8≤n. Both addition signatures retain the ordered-field instances, finite nonempty index, symmetry and quadrilateral inequality; the first retains commutation and the second pairwise commutation, involutions and the empty-list alternative. No binder was lost and nothing needed changing.

Every new sorried theorem received separate `simp`, `rfl` and `infer_instance` probes in copies: all nine attempts failed to close their goals. The opened near-matches above are not single-lemma proofs. None of the three statements is a definition restatement, boundary case or README Check, so no padding deletion is requested.

The four headlines are the power law (§1.7), charge theorem (§1.8(b)), raw cube theorem (§2.17(c)) and simultaneous two-sided sampling (§2.16). The standard sampling form is the native PMF theorem in Suggested, lines 51–57. The module docstring, lines 13–38, explicitly names the first three and residue sampling as not statable at the pins and identifies their missing internal, residue-field, flag, stack, clock and port carriers. The earlier family texts specify those carriers but do not put them in the pinned libraries. A generic metric-space theorem cannot replace them. The only own backticked name in the README is the sampling theorem and it is declared; the supplier unit's two names occur in its Lean fragment. There is no admitted data, set_option, arbitrary predicate substitute, invalid import or executable algorithm. Metadata's core=true agrees with the metric-geometric subject.

### Ownership and supplier interfaces

The package is a new Part of the established extraction family, not a second copy of a roadmap on main. The board package index and supplied open heads were read before resolving ownership. Main's CATZeroSpaces and ApproximateNashEquilibria were read alongside the earlier family designs. HyperfiniteLengthCategories and Parts II, III, IV, VI own the internal universe, residue arithmetic, length categories, flags and flag geometry; ExtractionOfGaussianFlags owns stacks and NoPort, and Part II owns Gossip. This package imports those interfaces and owns the charge-to-raw-cube construction.

In the table, “family text” means `packages/<cited roadmap>/design/README.md`, read at the available head; these are earlier entries in the merge order. Open-head SamplingFromExpandingNets means pull request #9158 at 095dbb5, file `TauCetiRoadmap/SamplingFromExpandingNets/README.md`. “Package addition” means the supplied CATZeroSpaces unit, whose main Layer 1 and numbering were checked. Every listed group of ids was opened; a row covers each external citation of the numbered sections and the corresponding Dependencies expansion.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SamplingFromExpandingNets §§1.1, 1.2 | #9158 §§1.1,1.2 | yes | Clocks, decks, balance and bit counts. |
| 1.1 | HyperfiniteLengthCategories §§2.5, 3.8 | family text | yes | Transfer and testability. |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 4.12, 5.14 | family text | yes | Scales, small types and scale gaps. |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.13 | family text | yes | Packets and tapes. |
| 1.2 | SamplingFromExpandingNets §§1.1, 1.6 | #9158 §§1.1,1.6 | yes | Exact-power seed port and clock negligibility. |
| 1.2 | HyperfiniteLengthCategories §2.5 | family text | yes | Transferred dyadic surjection. |
| 1.2 | HyperfiniteLengthCategoriesPartII §§1.1, 2.7, 4.12 | family text | yes | Comparison relations, lifts, averaging. |
| 1.3 | SamplingFromExpandingNets §2.8 | #9158 §2.8 | yes | Gap inequalities and e≤dim V. |
| 1.3 | CATZeroSpaces Layer 1, averaged commuting-permutation section; §1.4 in Dependencies | package addition §1.4 | yes | Residue version is derived in §1.3, not mistaken for a finite sum. |
| 1.3 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12, 4.13 | family text | yes | Square roots, averages, predicate telescoping. |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.13 | family text | yes | CN and nonnegative quadrilateral gap. |
| 1.4 | HyperfiniteLengthCategories §2.5 | family text | yes | Transferred XOR bijections. |
| 1.4 | HyperfiniteLengthCategoriesPartII §4.12 | family text | yes | Small sums and reindexing. |
| 1.4 | HyperfiniteLengthCategoriesPartVI §4.13 | family text | yes | Tapes and align for arbitrary internal row and column types. |
| 1.5 | SamplingFromExpandingNets §1.2 | #9158 §1.2 | yes | Deck refreshing and cap. |
| 1.5 | HyperfiniteLengthCategories §2.5 | family text | yes | Internal recursions and permutations. |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | family text | yes | Bit and product averages. |
| 1.5 | ExtractionOfGaussianFlagsPartII §4.15 | family text | yes | Approximate midpoint recursion up to iterCap. |
| 1.6 | SamplingFromExpandingNets §1.6 | #9158 §1.6 | yes | Nets and their variance/edge conventions. |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | family text | yes | Reindexing and iterated means. |
| 1.6 | ExtractionOfGaussianFlagsPartII §§1.2, 4.15 | family text | yes | Propagation and Gossip. |
| 1.7 | SamplingFromExpandingNets §1.1 | #9158 §1.1 | yes | Infinite clock scale. |
| 1.7 | HyperfiniteLengthCategoriesPartII §§1.1, 2.6 | family text | yes | Negligibility, residue arithmetic. |
| 1.7 | ExtractionOfGaussianFlagsPartII §1.2 | family text | yes | Moderate-time propagation. |
| 1.8 | SamplingFromExpandingNets §1.2 | #9158 §1.2 | yes | Balance for the mixture of seeds. |
| 1.8 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12, 5.14 | family text | yes | Scale arithmetic and finite averages. |
| 1.8 | ExtractionOfGaussianFlags §2.5 | family text | yes | NoPort includes dim=1 and the required clock. |
| 1.8 | ExtractionOfGaussianFlagsPartII §4.15 | family text | yes | Gossip. |
| 2.9 | SamplingFromExpandingNets §1.2 | #9158 §1.2 | yes | Balanced padding. |
| 2.9 | HyperfiniteLengthCategories §2.5 | family text | yes | Transferred finite extension. |
| 2.9 | HyperfiniteLengthCategoriesPartVI §4.13 | family text | yes | Purity, sew and align. |
| 2.10 | SamplingFromExpandingNets §2.8 | #9158 §2.8 | yes | The two recalled gap inequalities. |
| 2.10 | HyperfiniteLengthCategoriesPartII §4.12 | family text | yes | Product averages and reindexing. |
| 2.10 | HyperfiniteLengthCategoriesPartVI §4.13 | family text | yes | CN and two-pair midpoint bound. |
| 2.11 | HyperfiniteLengthCategories §2.5 | family text | yes | Interval layout and cap identities. |
| 2.11 | HyperfiniteLengthCategoriesPartII §4.12 | family text | yes | Means on streams. |
| 2.11 | ExtractionOfGaussianFlags §2.5 | family text | yes | Charge's no-port setting. |
| 2.11 | ExtractionOfGaussianFlagsPartII §4.15 | family text | yes | Run existence with specified precision. |
| 2.12 | HyperfiniteLengthCategoriesPartII §4.12 | family text | yes | Means of the midpoint comparison. |
| 2.12 | HyperfiniteLengthCategoriesPartVI §4.13 | family text | yes | Two-pair inequality. |
| 2.12 | ExtractionOfGaussianFlagsPartII §1.2 | family text | yes | Propagation of b+4tφ. |
| 2.13 | SamplingFromExpandingNets §1.2 | #9158 §1.2 | yes | Coin and stream refresh. |
| 2.13 | HyperfiniteLengthCategories §2.5 | family text | yes | Internal future-road identities. |
| 2.13 | HyperfiniteLengthCategoriesPartII §§4.12, 4.13 | family text | yes | Exchange of averages and exact telescoping. |
| 2.14 | HyperfiniteLengthCategoriesPartII §4.12 | family text | yes | Charge variance and column averages. |
| 2.14 | ExtractionOfGaussianFlagsPartII §1.2 | family text | yes | Full-mask error propagation. |
| 2.15 | HyperfiniteLengthCategories §2.5 | family text | yes | Finite-support permutation extension. |
| 2.15 | HyperfiniteLengthCategoriesPartII §4.12 | family text | yes | Nonnegative summand bounded by total sum. |
| 2.16 | SamplingFromExpandingNets §2.8 | #9158 §2.8 | yes | Unit flags have squared distance ≤1. |
| 2.16 | ApproximateNashEquilibria §3.1 | main, lines 317–349 | yes | Finite one-sided sampling, used for both signs. |
| 2.16 | HyperfiniteLengthCategories §2.5 | family text | yes | Transfer of the finite sampling theorem. |
| 2.16 | HyperfiniteLengthCategoriesPartII §§2.7, 3.8, 4.10, 4.11, 4.12 | family text | yes | Internal approximation, uniform bounds, probabilities, expectations and averages. |
| 2.16 | HyperfiniteLengthCategoriesPartIII §4.17 | family text | yes | Dimension of a small product. |
| 2.16 | HyperfiniteLengthCategoriesPartVI §4.11 | family text | yes | Squared distances add in the product. |
| 2.16 | ExtractionOfGaussianFlags §2.4 | family text | yes | Stack closure for the sample type small at both scales. |
| 2.17 | SamplingFromExpandingNets §1.2 | #9158 §1.2 | yes | Balanced splice and averaging. |
| 2.17 | HyperfiniteLengthCategoriesPartII §4.12 | family text | yes | Pair statistics and averaged gaps. |
| 2.17 | HyperfiniteLengthCategoriesPartVI §4.13 | family text | yes | Rect and packet/tape permutation interfaces. |
| 2.17 | ExtractionOfGaussianFlags §§2.4, 2.5 | family text | yes | Stacks and NoPort. |
| 2.17 | ExtractionOfGaussianFlagsPartII §4.15 | family text | yes | Gossip used to construct the good run. |
| CATZeroSpaces addition §1.4 | CATZeroSpaces §1.3 | main, lines 158–202 | yes | Reshetnyak implies the four-square inequality in clause (v); clauses (i)–(iv) follow by the explicit sum argument. |

The additional scope/convention citations resolve too: HyperfiniteLengthCategories §§3.6 and 4.9–4.12 (internal types and legality); PartIII §§2.4, 3.9, 4.15 and 4.17 (length categories, objects and products); PartIV §§1.2–1.4 (flags and operations); PartVI §§3.10 and 4.11 (distance and product flags); ExtractionOfGaussianFlags Conventions, §§2.7–2.9 and 3.12 (constants, fields, extraction, reading and trial charge). The comparison-only citations were checked in MetricPoincareInequalities §§2.5–2.7 and 3.9, SamplingFromExpandingNets §2.9, ArithmeticTensorProductFormulaPartV §4.1, and CATZeroSpaces §§1.1 and 1.3. In particular, exact finite CN averaging is not being replanned as a new owned result; the new results allow residue-valued geometry and explicit midpoint errors.

Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, ObstructionToMixingPartIII, ObstructionToMixing and GlobalAndLocalRegisters from the closest-roadmap lists. Nets, clocks and balanced draws belong to SamplingFromExpandingNets; its Part II owns its later sampling/extraction interfaces. The obstruction roadmaps' diagrammatic cubes, tapes and gates are different typed constructions from mask-indexed flag cubes. Register completeness belongs to GlobalAndLocalRegisters; the common foundational carriers belong to HyperfiniteLengthCategories. No conflicting ownership was found. The only shared supplier identifier requiring action is C01. No dropped cited id or second copy of this roadmap on main was found.

The dependency and section checks returned:

```text
depcheck: 158 roadmaps, 827 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 2959c83e5c5b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward edge, cycle, unresolved prerequisite or missing supplier addition remains. The CATZeroSpaces unit is general to that supplier's subject, derives its assertions from the stated sum argument and §1.3, and fits the end of main's Layer 1. Its Lean companion is supplied and elaborates with the existing imports. It neither edits the supplier's old statements nor leaves a contract to be supplied later.

### Downstream use

The statements selected from the Summary and the named next consumer are the charge theorem, raw cube theorem and the two-sided sampling theorem used to freeze the pair statistics. The first two require future carriers and are correctly named in the Lean docstring; the third has been elaborated in its exact native form. The elaborated witness, with the same binders as Suggested, is:

```lean
(P : PMF J) (hP : P.support.Finite) {b : ℝ} (hb : 10 ≤ b)
(f : I → J → ℝ) (hf : ∀ i, ∀ j ∈ P.support, |f i j| ≤ b)
(hI : Real.log (Fintype.card I) ≤ b) {n : ℕ} (hn : b ^ 8 ≤ n) :
∃ x : Fin n → J, (∀ k, x k ∈ P.support) ∧
  ∀ i, |(∑ k, f i (x k)) / n - ∑' j, (P j).toReal * f i j| ≤ 1 / b
```

This uses only `[Fintype I]`, arbitrary J, and the explicitly finite support; it needs no topology or measurability on J. The support subtype is a nonempty finite action type. Applying ApproximateNashEquilibria §3.1 to both signs, scaled by 2b, gives precision 1/(2b²); for b≥10 and n≥b⁸ its strict logarithmic condition holds. This supplies the exact two-sided conclusion, rather than assuming it.

Downstream use: charge theorem, 7 clauses: scale and ledger bound → Conventions and HyperfiniteLengthCategoriesPartII §§1.2, 5.14; NoPort clock and dimension → ExtractionOfGaussianFlags §2.5; Gossip → ExtractionOfGaussianFlagsPartII §4.15; arbitrary file → §1.8; legal unit flags and price/variance relation → §1.8(a); positivity and non-tininess → §§1.7–1.8; renaming, single-flip and gate prices → §1.8(b), using §§1.3–1.4.

Downstream use: raw cube theorem, 10 clauses: scale/NoPort/Gossip/file → §1.8 and the preceding suppliers; stack object and positive moderate dimension → §2.16 with ExtractionOfGaussianFlags §2.4 and HyperfiniteLengthCategoriesPartIII §4.17; legal unit cube → §2.17(a); short reading → §§2.9, 2.17; price → §1.8; singleton signal → §§2.14, 2.17; linear growth → §§2.13, 2.17; gate error → §§2.12, 2.17; renaming error → §§2.15, 2.17; rectangle error → §§2.15–2.17. These are precisely the inputs consumed by ExtractionOfGaussianFlagsPartIV from §2.17(c).

Downstream use: two-sided sampling, 6 clauses: finite function index → native Fintype; finitely supported probability → PMF plus hP; supportwise bound and b≥10 → §2.16(c); logarithmic family size and n≥b⁸ → §2.16(c); supported tuple → ApproximateNashEquilibria §3.1 applied on the finite support; simultaneous absolute error → the two signed functions in §2.16(c). The residue version is provided by §2.16(a), using HyperfiniteLengthCategoriesPartII §§2.7, 3.8, 4.10–4.12, and the product normalization by §2.16(b).

### Fidelity to the filed text

The 17 numbered sections of the filed text, board issue 42165, were compared with their package counterparts. Scope, standing conventions, constants, statuses and the ultimate extraction programme were compared as well. The formal-library status remains T1 and proved in that development; it has not been weakened to a conjectural or conditional status. Supplier names are expanded and their old unlayered numbers follow the same text to its present layered ids.

| filed section (board issue 42165) | package section | disposition |
| --- | --- | --- |
| §1 Sizes and room | 1.1 | reworded; Route renamed Seeds, same cardinal estimates |
| §2 Failed-port witness | 1.2 | reworded, same non-negligibility and constant 50 |
| §3 Energies | 1.3 and CATZeroSpaces addition §1.4 | cited: SamplingFromExpandingNets §2.8 for the recalled bounds; general finite statement moved to its supplier, all clauses retained |
| §4 Flips and grains | 1.4 | same generality restored after F01; cflip/pflip are terminology changes |
| §5 Draws and walk | 1.5 | reworded; right composition explicit |
| §6 Trails | 1.6 | reworded as smoothings; original theorem retained |
| §7 Power law | 1.7 | same; added generalization remains alongside it |
| §8 Charge | 1.8 | same; manuscript comparison uses verified printed pages |
| §9 Padding | 2.9 | same |
| §10 Mean squares | 2.10 | cited: SamplingFromExpandingNets §2.8(a) for the two recalled inequalities; other clauses retained |
| §11 Board and good runs | 2.11 | reworded interval and length notation, same five Good conditions |
| §12 Stability | 2.12 | same |
| §13 Roads and drift | 2.13 | reworded pot/fare terminology, same negative quarter-bill term |
| §14 Signal | 2.14 | same |
| §15 Moving blocks | 2.15 | corrected: F02; the previously missing Good, time and stream hypotheses remain, as required by Kayak/Spread |
| §16 Freezing | 2.16 | same residue and freeze statements; standard theorem is added as (c) |
| §17 Raw cube | 2.17 | same Print/Raw clauses and theorem |

Filed text: 17 sections compared; departures: none.

### Beyond the filed text

The explicit dimension-dependent variants in §§1.3(f), 1.6(e), 1.7(a) and 2.10(c), the native standard sampling statement §2.16(c), and the additional computed Checks are retained beside the filed statements. The finite CATZeroSpaces unit implements the filed general addition at its proper supplier. The new empty-row/empty-column Check explains the restored generality rather than changing a target. The dimension estimates were tested above and follow from the squared-distance bound and the two-pair midpoint inequality; the finite sampling route and its constants were checked against the stated supplier.

Source independence: 26 passages compared with 2 sources: the 17 section statement passages, four manuscript comparisons and five further passages (size conventions, the dyadic-lift route, smoothing propagation, moving blocks and the sampling docstring). No copied expressive prose or reused tables, figures, data or exercises was found. Largest share: OAI26lib, 17 of 21 section-level locator/comparison blocks. Its file/import organization and OAI26TSF's contents, printed p. 15, were compared with the package: the two layers follow charge and raw cube, with §§1.2→1.7→1.8 and §§2.9→2.11→2.12→2.13→2.15→2.17 forced by their Needs lines; there is no source chapter arrangement transplanted here.

Research link: OpenAI (2026), OAI26lib Current/Power, Current/Charge and Kayak/Raw, supplies the energy and cube constructions in the Gaussian-flag extraction programme. OAI26TSF §13 and Theorem 13.5 connect extraction to its arithmetic finiteness argument. This is supported by the opened sources and the README's named consumer chain.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by” the named formal developments, covers the publication, authorship and fit tests for the unrefereed OpenAI collection here. Power, charge, sampling and raw cube are carried there. The field is metric geometry and length-category mathematics; native finite sampling meets Mathlib directly and the remaining carriers have named earlier owners.

## Not verifiable

The external OpenAI development was read at the named declarations and proof terms, but was not rebuilt or subjected to a complete transitive axiom audit. The successful local elaborations check signatures, not proofs of the admitted targets. The internal universe, residue fields, length categories and flag/stack carriers are planned supplier interfaces and cannot yet be elaborated as this package's three principal geometric headlines at the pins; the module docstring records that limitation. No cited source text needed for this review was inaccessible.

Automatic checks set aside as false positives: the suggestion that CATZeroSpaces §1.4 is available only through an open revision and that revision must merge first. The package supplies its own §1.4; the actual remaining issue is the identifier collision C01. Family-citation lookup leads were resolved against the earlier board texts, not treated as absent suppliers.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f074876657bd65f3708dff8fe037fac1cf2afeac", "job": "REV-PKG-ExtractionOfGaussianFlagsPartIII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
