<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46671#issuecomment-8097260016 -->
Review (codex) of cd88318

Verdict: needs_changes

**Source independence:** 26 passages compared with 2 sources: the 17 section statements, four manuscript comparisons and five additional passages (the size conventions, §1.2's dyadic route, §1.6's propagation route, §2.15's permutation route and the sampling docstring). No copied nonmathematical prose, tables, figures or exercises was found. Largest share: OAI26lib, 17 of the 21 section-level source locator/comparison blocks. Its 30 source files and import structure were compared with the two layers; OAI26TSF's contents on printed p. 15 and §13.2's subsections were also read. The layers are organized around charge and raw cube, with the dependency chains §§1.2→1.7→1.8 and §§2.9→2.11→2.12→2.13→2.15→2.17 forcing the construction order; no expository chapter sequence is adopted. The formal library has files and imports rather than a prose table of contents.

**Research link:** OpenAI (2026), OAI26lib Current/Power, Current/Charge and Kayak/Raw, develops the flag-energy and cube constructions used by the extraction programme. OAI26TSF §13 and Theorem 13.5 connect that programme to the arithmetic finiteness argument. This connection is supported by the opened source texts and the README's stated chain of consumers.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by” the named formal developments, covers the unrefereed OpenAI collection's publication, authorship and fit tests. Power, charge, empirical sampling and raw cube are carried there. The subject is mathematics: metric inequalities and flags in length categories. Native finite sampling connects directly to Mathlib; the remaining carriers have named earlier roadmap owners.

1. **F01** (P2) Section 1.4 unnecessarily restricts the row and column types to internally finite types.

   The opening of §1.4, `packages/ExtractionOfGaussianFlagsPartIII/README.md`, line 122, prevents an implementer from obtaining the filed flip and renaming statements for every testable tape type. The filed text, §4 of board issue 42165, does not require the column and row types themselves to be internally finite; smallness of U is imposed specifically in (b). This is also the generality of OAI26lib, `Current/Flip.lean`: U and R are arbitrary internal objects at extraction line 34; the energy section assumes testability of `Tape U R` at line 80; `cost_single` at lines 84–85 adds no finiteness assumption; `cost_flip` and `cost_mask` add G-smallness of U at lines 92 and 101.

   The restriction is not implied by testability of the tape. Take U to be the standard internal natural-number type and R empty. The internal maps R → (U → Bit) form a singleton, hence a testable type; every tape permutation is the identity, every energy is 0, and (a) reads 0 ≤ 6·0 + 4·0. The package excludes this instance solely because U is not internally finite. Conversely, U empty and R the standard internal natural-number type gives the same singleton, with U small and the sum in (b) equal to 0. Delete “internally finite” from the opening sentence, retaining internality, testability of the tape, and the specific smallness assumptions in (b) and (d). Both witnesses then fall within the statement and give 0 = 0. This is a departure from the filed generality, not a counterexample to the restricted inequality.

**Summary.** Changes are needed because §1.4 restricts the filed statement to internally finite row and column types, excluding admissible degenerate tapes. The mathematical routes, sampled source locators and three new Lean signatures otherwise pass the checks described below. There are two small corrections, concerning a supplier section number and an error term in a Check, and no format notes.

## C01 — Two additions propose CATZeroSpaces §1.4, so the second to merge must renumber its addition and citations.

The proposed id in `packages/ExtractionOfGaussianFlagsPartIII/additions.json`, line 2, is free on main, whose Layer 1 ends with §1.3. However, pull request #8409, ArithmeticTensorProductFormulaPartV, adds a different §1.4 in `TauCetiRoadmap/CATZeroSpaces/README.md`, lines 204–230: the real-valued translation inequality on a finite abelian group. This package adds the more general ordered-field inequality for commuting permutations, including the translation specialization. Both belong to CATZeroSpaces. The second to merge renumbers its addition and its citations; this package does not need to depend on the other revision merely to supply its own addition.

## C02 — The constant-weight Check omits the contribution of 4Nε after substitution.

In the second Check of §1.7, `packages/ExtractionOfGaussianFlagsPartIII/README.md`, line 209, substituting T(n) ≤ W + 4Nε into §1.6(d) gives W ≤ 4W + 16Nε + 0.12W + 12Nε. With ε = W/(10000N), the right side is 4.1228W, rather than the displayed 4.1212W. Add the missing 0.0016W term. The Check's point survives: both coefficients exceed 1, so the constant weight yields no contradiction. No headline or bound used in its proof changes.

## Verified sound

The review covered all 17 numbered sections, every Check and proof route, the four headline statements, the two declarations and five mathematical clauses of the CATZeroSpaces addition, metadata, the source manifest and the filed specification. The seeded sample comprises §1.1–§1.4, §1.6–§1.8, §2.9–§2.15 and §2.17; §1.5 and §2.16 were reviewed as well. No source locator is marked unverified in the package. No package file under review was changed. There are no maintainer notes to adjudicate and no earlier package review.

The earlier design corrections remain present: §1.3(f), line 103, keeps “The second claim of (a) keeps its hypothesis dim V = 1”; §2.15, line 401, says “For (b) and (c), let Y be good for (f, X, r)”; and the Summary, line 9, includes “1 ≤ n ≤ iterCap” and moderation at G. These repair design findings F01, F02 and F03 respectively. The dimension estimates, the run-dependent stability estimates and all four Summary statements were checked again, including the analogous clauses in §§1.6(e), 1.7(a), 2.10(c) and 2.17. The authorized correction of filed §15 is retained; it does not authorize the extra finiteness restriction in §1.4.

### Sources and statuses

OAI26lib was read at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. In the following table, filenames are relative to its `lean/OAI/NumberTheory/EllipticRank/XTR/` directory. These are declaration locators, not page claims. The statements, surrounding variable blocks and proof terms were read as text; this was not a rebuild of that external development. The listed generalizations are proved by the README's routes rather than attributed to an absent source theorem.

| section | source files and decisive declarations opened | comparison with the package |
| --- | --- | --- |
| 1.1 | Current/Air: Air, Air.log, pen, Breeze, lift_small; Kit: vertex_size, gen_size, route_size, room; Room: Room; Mask: Draw; Cycle: Toss, Route | The cardinal exponents and both room inequalities agree. Kit uses steps for the package's ℓ. |
| 1.2 | Current/Room: avg_lift, dyad, surj, Room.witness | The dyadic seed lift loses at most a factor 2, giving 50 from the port's 100. Nonemptiness and legal unit flags are retained. |
| 1.3 | Current/Energy: e_via, e_unit, perturb, step_one, variance_via, variance_step; Action: cost_one, cost_nonneg, cost_inv, cost_comp, cost_enflo, cost_sections, cost_shift | Unit dimension is needed for the error coefficient 2 and the bound e ≤ 1. The source's small index, commutation, involution and nonempty averaging hypotheses are present. Clause (f) is separately derived. |
| 1.4 | Current/Flip: ren_column, ren_mul, single_rename, cost_single, cost_flip, cost_mask, cost_all; Grain: grain_mean, flatten, grain_total | Formulas and coefficients agree; the package's extra finiteness restriction is R01. |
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

The four manuscript comparison paragraphs were checked against OAI26TSF: Definition 13.10 on printed p. 354 and the walk, truncation and matching discussion on p. 356; generator costs, retirement drift and the refresh signal on p. 357; and §13.2.4 beginning on p. 358, including its two numbered claims and ensuing Euclidean comparison. Theorem 13.5 starts on printed p. 350 in §13, which starts on p. 348. These comparisons do not substitute manuscript hypotheses or conclusions for the formal collection's charge and raw cube. Both cited works are recorded once in the manifest; no further source was fetched.

### Adversarial computations

The following records actual computations, not claims that finite tests prove the nonstandard theorems. Finite scalar and permutation models test the algebra and conventions; the infinite-size conclusions use the cited transfer, averaging and scale results. Write B = res(β), C = res(cols), N = res(n), and W for the initial variance in §1.7. The zero object makes e, D, variance and energy zero; it cannot satisfy NoPort's dimension-one clause. Every displayed inverse denominator is protected by positivity, nonempty finite averaging, or dim W ≥ 1. Empty testable types are allowed where no nonempty average is taken.

| statement | instances tried | values computed on the two sides | result / change |
| --- | --- | --- | --- |
| Conventions: variance and cyclic Γ | Constant flags 0,1 on a unit object; alternating and repeated corners | variance(0,1)=1/2; Γ(0,1,1,0)=0; Γ(0,1,0,1)=4 | Signs and variance normalization agree. |
| 1.1: sizes and room | Vertex, generator and powered seed exponents | log₂(card Vertex)=2^60 β^1600; seed exponent=(3β^500+1)β^1100; h/(2^40 s)=2^20/(3+β^-500)>1. Also cols·chunks=2^60 β^1100=2^60ℓ. | The room has a genuine seed reserve; arithmetic agrees. |
| 1.1: closure and empty carriers | Empty type, singleton, two bits; maps from empty domain | card=0,1,2 respectively; card(∅→Bit)=1=2^0; 0!=1=0^0 | No cardinality division by zero is used. |
| 1.2: dyadic lift | Three seed values, lifted from four points with one repeated value; nonnegative indicator of a singleton | Original mean=1/3; lifted means=1/4 or 1/2; each ≤2/3. Every fibre is nonempty and of size at most 2. | Factor 2 is sufficient; a falsely uniform lift would give 1/3 for both. |
| 1.3(a),(b) | Two flags 0,1, swap, exact midpoints | E=1; variance X=1/2; variance Y=0; bound 1/2−1/2=0. For comparison to the constant midpoint, 1/2≤6·1/4=3/2. | Correct. |
| 1.3(f), 1.6(e), 2.10(c) | Dimension 4, x=z=0, y=1, w=1/2; dimension 0 | ε=1, e(x,y)−e(z,w)=3; old allowance 2, new allowance 5. At dimension 0 all energies vanish and 2√0=0≤1. | The generalized coefficient is necessary and adequate; e≤1 is not generalized. |
| 1.3(c)–(e) | g=(01), h=(12) on scalar points 0,1,2; empty involution list; translations on one bit | Eg=Eh=2/3; Egh=2; 2≤8/3 but 2>4/3. Empty product energy=sum=0. One-bit shift: E(swap)=1≤4·(0+1)/2=2. | Commutation, base case and averaging factor are substantive. |
| 1.4 | One row and one column; empty mask; R01's empty rows or empty columns | variance=(0+1+1+0)/4=1/2=(Eid+Eswap)/2. Empty mask energy=0. Infinite U/empty R and empty U/infinite R both have one tape and every energy 0. | Formulas pass; restore both excluded singleton-tape cases, R01. |
| 1.4: renaming direction | Column cycle 0→1→2→0, one bit initially in column 0 | Forward renaming puts the bit in column 1; inverse convention puts it in column 2. | The specified conjugation has the forward convention. |
| 1.5 | g₀=(01), g₁=(12), both coins true; a current-coordinate indicator | Right walk sends 2→1→0; left walk sends 2→2→1. For f(x,j)=1[x_t=j], diagonal average=1 whereas independent average=1/2. | Right composition and the past-dependence hypothesis are necessary. |
| 1.6 | Identity seeds, X=(0,1), exact constant-in-time run | edge=0, variance=1/2; drop bound is 1/2≤1/2+4ε; lag bound is 1/2≤2+12Nε. At n=0 the initial family is X. | Errors have the stated sign; existence and propagation bounds are separate. |
| 1.7, headline power law | Weighted contradiction; n=1; constant weight | 8/21+6/50+12/10000=26363/52500<1; u(0)=1,u(1)=21, so T(1)≤2W/21. Constant weight yields coefficient 10307/2500=4.1228. | Headline route passes; constant-weight Check needs C02. |
| 1.8, headline charge | Mixture weights; p=100r/C^10 | 1/2+1/4+1/4=1; renaming/δ≤800/C²; gate/δ≤400/C; piece-flip bound/(2^80r)=20000/2^20=625/32768<1. | All charge constants have room; variance/r=C fixes the price. |
| 2.9 | Four columns, mask {0,2}, slot 0→0,2→1,1→2,3→3; all 256 input/dummy pairs | pad(x,y)=(x₀,y₂,x₂,y₃); each of the 16 output tapes has 16 preimages, so each probability is 1/16. Empty mask gives a permuted dummy; full mask gives x. | Balance and both boundary cases agree. |
| 2.10: soft and midpoint estimates | Scalar quadruples in {0,1/2,1}; t=1,2,10; square and alternating corners | 243 soft comparisons hold. For (x,y,z,w)=(0,1,0,0), t=1: 1≤2. All 81 exact midpoint comparisons give equality. Alternating 0,1,0,1 has Γ=4 and midpoint-distance square=0=1−4/4. | The negative quarter-gap term and pairing order agree. |
| 2.10: padding | Equal masks, then one added column | Added-column term is 0, then 8·2^80r; total bounds are 2δ and 2δ+8·2^80r. | No spurious cost per unchanged column. |
| 2.11 | Layout test short=2, rounds=2, cols=12; first lengths (1,2) | off(0),off(1),off(2)=2,6,10; deck={0,1}; first blocks={2},{4,5}; bulk={10,11}. Block sizes 1,2 and intersection size 0. | Layout test only, not a substitution for the infinite scale budget. |
| 2.12 | t=0; maximum accumulated midpoint error | Initial allowance b becomes b+δ; at rounds the error is 4r/B^950, whose ratio to δ is 4/B^150<1. Empty nesting difference gives 3δ. | Uniform past-mask premise supplies propagation. |
| 2.13 | Alternating scalar rectangle in one exact step; summed drift | Old mean-square term=1, bill=4, new term=0=1−4/4. After summing, bound/target=4/B+16/B^955<1. | Bill has the correct sign; averaging introduces no missing time factor. |
| 2.14 | Suppose every bulk column cost≤r/100; signal rearrangement | Upper variance ratio≤0.112<1. For the distinguished flip, (1/100−6/10000)/24=47/120000>1/100000. | Both contradictions have positive margins. |
| 2.15(a) | A={0},B={1},L={1},R={2} | Cycle (012) maps A→L,B→R and fixes 3; the unions need not be disjoint across source and target. | Finite injection extension is sufficient. |
| 2.15(b),(c) | Arbitrary run negative control; constants with C=10, B=10 as arithmetic tests | If Y({u})=1 and every other mask reads 0, a swap u↔v changes D by 1, larger than r/C≤1/C². With Good, move bound at C=10 is 2/100+6/10000=103/5000<1/10. Length-count factor at B=10 is (1001)²/10^7+6/10^62<1. | Good excludes the negative control. Finite values test the algebra, not the nonstandard hypotheses. |
| 2.16(c), Lean headline | One indicator on a fair bit, b=10,n=10^8; empty I; point mass | Half zeros/half ones gives empirical mean=expectation=1/2, error 0≤1/10. All ones gives error 1/2>1/10. Empty I has log(card I)=log 0=0, no inequalities to satisfy, but sample support remains nonempty. Point mass gives error 0. | Existence is not vacuous or automatic; no n=0 case can satisfy n≥b^8. |
| 2.16(b): freeze | Two sampled unit objects, squared pair costs 0 and 1 | Product dimension=2; product squared distance=1; normalized cost=1/2=(0+1)/2. Omitting normalization would give 1. | Correct dimension denominator and row-equality preservation. |
| 2.17: shapes | All 16 binary membership patterns of four masks | Rect holds for 0000,0011,0110,1001,1100,1111, exactly 6 patterns. S=a∩d,T=b\(a\d),A=a\d,B=d\a reconstruct all 6, with A∩B empty and S,T disjoint from A∪B. | Both directions of the rectangle encoding checked. |
| 2.17, headline raw cube | Signal, growth, gate, renaming and rectangle transfers from Print | Signal slack/r=9/10^6−B^-800>0. Growth at S=∅ has error≤13δ versus 2^100r. Gate/μ≤3B^-763; renaming/μ≤4B^-763; rectangle/μ≤B^-1+6B^-763<1. | All five raw estimates fit the same price and scale. |
| CATZeroSpaces addition (i)–(iii) | Every permutation of {0,…,n−1}, n=1,…,5, D(x,y)=(x−y)²; every commuting pair | 153 inverse-energy equalities; 983 commuting pairs with RHS−LHS between 0 and 32. Noncommuting transpositions give full LHS=4>8/3=RHS. | Commutation is essential; general algebraic averaging proof agrees. |
| CATZeroSpaces addition (iii)–(v) | Coordinate flips on unit square; D≡1 and empty product; singleton with D=0 | Eg=Eh=1,Egh=2: 4=4 and 2=2. D≡1 satisfies 2≤4 but empty-product energy 1 exceeds empty sum 0. With zero diagonal, both are 0. | Empty-product hypothesis is retained; real CAT(0) and exponent-two specializations agree. |

### Library and Lean checks

The pins read from `lake-manifest.json` are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The main roadmap checkout is 8adc4cb047645acb0c6010c6c7fa5b732b92156a. The following declarations were opened at those pins, rather than inferred from their names:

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

Object searches covered finite empirical approximation, permutation energies and commuting involutions, quadrilateral inequalities, hyperfinite/testable types, residue averages, flags, Gossip, NoPort, stacks and raw cubes. The finite cardinality and permutation-extension results are cited rather than redeclared. No target duplicating a pinned declaration was found. The only own backticked theorem name in this README is `exists_sample_abs_sub_tsum_le`, and it is declared; the two own names in the supplier unit are declared in its companion Lean fragment.

`lake env lean` on `packages/ExtractionOfGaussianFlagsPartIII/Suggested.lean`, run from the pinned content checkout, succeeded with its one `sorry` warning and no errors. Inserting the two addition declarations at the end of the main CATZeroSpaces namespace in a separate copy also succeeded: 22 `sorry` warnings in total, 20 from the supplier's existing statements and two from this addition. No missing Tau Ceti object file needed building. `#check @name` was run for all three new declarations. The sampling signature retains finite support, b≥10, the supportwise bound, the logarithmic bound and n≥b^8; the addition retains symmetry, the four-point inequality, commutation, involutions and its empty-list alternative. No section binder was lost.

For each of the three sorried declarations a separate-copy probe tried closing the goal with `simp`, `rfl` or `infer_instance`, using closing alternatives so a successful but incomplete simplification would not suppress the later attempts. All three goals remained unproved. The opened library candidates above are not one-lemma proofs of these goals. None of the three declarations is a boundary case, a definition restatement or a README Check. No padding correction is proposed.

The four README headlines are explicitly listed in the module docstring, lines 13–38. The standard two-sided sampling theorem is present at lines 51–57 on native finite types and PMFs. The power law, charge theorem, raw cube theorem and residue sampling theorem require the named internal universe, scale, flag and stack carriers. The suppliers' roadmaps specify those carriers, but the pinned libraries do not implement them; the docstring names that obstruction rather than introducing arbitrary predicates or admitted data. The file's namespace, imports, theorem form and documentation are appropriate. The supplier fragment intentionally gets its imports and namespace from CATZeroSpaces. Neither file adds `set_option`, an axiom or sorry'd data.

### Ownership and supplier order

The main versions of CATZeroSpaces and ApproximateNashEquilibria, the available earlier family designs, and the supplied open-head texts were read. ExtractionOfGaussianFlagsPartIII is not a second copy of a roadmap already on main. The package extends the established family in a new Part; it imports its universe, length categories, flag geometry, port and stack interfaces rather than replanning them. Its recurrence definitions describe mathematical objects and existence results, not executable algorithms.

The available family texts are `packages/<name>/design/README.md`: HyperfiniteLengthCategories (§§2.5, 3.6, 3.8, 4.9–4.12); HyperfiniteLengthCategoriesPartII (§§1.1–1.2, 2.6–2.7, 3.8, 4.10–4.13, 5.14); HyperfiniteLengthCategoriesPartIII (§§2.4, 3.9, 4.15–4.17); HyperfiniteLengthCategoriesPartIV (§§1.1–1.4, 3.10); HyperfiniteLengthCategoriesPartVI (§§3.10, 4.11, 4.13); ExtractionOfGaussianFlags (Conventions and §§2.4–2.5, 2.7–2.9, 3.12); and ExtractionOfGaussianFlagsPartII (§§1.2, 4.15). These are planned interfaces, not claimed implementations at the pins. All are earlier suppliers in the merge order.

For open roadmaps, the relevant files are `TauCetiRoadmap/<name>/README.md` at their supplied heads: SamplingFromExpandingNets, pull request #9158 at 095dbb5; SamplingFromExpandingNetsPartII, #9109; ObstructionToMixing, #9253; GlobalAndLocalRegisters, #9167; MetricPoincareInequalities, #8467; and the CATZeroSpaces addition in #8409. The following table resolves every external supplier item of the numbered sections' Needs lines, including the section-level expansion in their Dependencies paragraphs. A grouped citation has been checked at each listed id. “Family text” means the path specified above; “addition” means the unit shipped in this package.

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
| 1.4 | HyperfiniteLengthCategoriesPartVI §4.13 | family text | yes | Tapes and align; does not impose R01's extra restrictions. |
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

The remaining contracts and comparison citations were resolved too. HyperfiniteLengthCategories §§3.6 and 4.9–4.12 supply internal carriers and legality; HyperfiniteLengthCategoriesPartIII §§2.4, 3.9 and 4.15–4.17 supply length categories, objects, products and their dimensions; HyperfiniteLengthCategoriesPartIV §§1.2–1.4 supplies the flag operations; PartVI §§3.10 and 4.11 supplies distance and products. The vocabulary contrasts in the Conventions point to the actual different notions: PartIII §4.15's injection, PartIV §1.1's grain and §3.10's pairing, and ExtractionOfGaussianFlags §§2.9 and 3.12's reading and trial charge. None is used to manufacture another owned carrier.

The closest-roadmap scopes distinguish the actual overlaps: SamplingFromExpandingNets owns clocks, decks, ports and exact gossip (§§1.1, 1.2, 1.6, 2.8–2.9; scope at lines 1274–1318), whereas this package adds noisy right-walk smoothing and its witness. MetricPoincareInequalities owns finite CN-space averaging and lazy-walk witnesses (§§2.5–2.7 and 3.9, scope at lines 1089–1151); the comparisons at README lines 116, 186 and 212 identify the changed setting and constants. ObstructionToMixing §4.20 (lines 707–723, #9253) applies the one-sided sampling theorem twice to its design indicators; it does not own the general arbitrary-PMF statement here. SamplingFromExpandingNetsPartII's sampling property and flag-ray extraction (scope lines 663–673, #9109) are different from empirical finite sampling. GlobalAndLocalRegisters owns registers and depth completeness (scope lines 592–607, #9167), used through the earlier Gossip supplier. CATZeroSpaces owns the averaged quadrilateral addition, with C01 resolving the id collision. ArithmeticTensorProductFormulaPartV §4.1(a) uses its finite exponent-two translation case.

Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, ObstructionToMixing, GlobalAndLocalRegisters and MetricPoincareInequalities; clocks/decks/ports/exact gossip belong to SamplingFromExpandingNets, finite CN midpoint and walk inequalities to MetricPoincareInequalities, registers/depth completeness to GlobalAndLocalRegisters, and one-sided finite sampling to ApproximateNashEquilibria; the noisy residue smoothing, charges, mask runs, raw cubes and general two-sided sampling are owned here. The main-vocabulary and results/headings lists were empty. No conflicting change to this roadmap or dropped cited id was found.

The dependency and section commands gave:

```text
depcheck: 157 roadmaps, 819 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 8adc4cb04764 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward or cyclic supply was found. The CATZeroSpaces unit is supplied, rather than left as a gap; its id and layer are valid against main. It appends to the end of Layer 1, has a Needs line and a visible general proof, and changes no existing supplier statement. No unrelated supplier changes are requested. The core metadata is appropriate for the metric/flag geometry developed here.

### Headline use and fidelity

The downstream test used the charge and raw cube from the opening Summary and the standard sampling theorem from §2.16(c), with the power law checked as the charge's deep intermediate theorem. The next consumer, `packages/ExtractionOfGaussianFlagsPartIV/design/README.md`, lines 5–12 and 34–48, uses the raw cube, its normalized costs and these same sizes. Its declarations are not imported into this package.

Downstream use: charge theorem, 7 clauses: scale and dimension → ExtractionOfGaussianFlags §2.5(c) plus ledgerD≤G; Gossip → ExtractionOfGaussianFlagsPartII §4.15(c); file and mixed net → §1.8(a); admissible room → §1.1; nonnegligible low-energy witness → §§1.2 and 1.7; positive non-tiny price with variance=C·r → §1.8(b); renaming/gate/column-flip bounds → §§1.8(a), 1.4 and 1.8(b).

Downstream use: raw cube theorem, 10 clauses: charge → §1.8(b); good run → §2.11(a); sampled stack and legal unit flags → §§2.16(b), 2.17(a) and ExtractionOfGaussianFlags §2.4(b); dimension≥1 and ledger moderation → §2.16(b); reading only S → §§2.9, 2.11 and 2.17(a); positive non-tiny r → §1.8(b); singleton signal → §2.14(d) and Print error; linear growth → §2.13(b) and Print error; focused gate/local renaming errors → §§2.12(b)–(c), 2.17 compatibility and §2.17(b); rectangle error → §§2.15(c), 2.17's shape identity and the six Print comparisons.

Downstream use: standard two-sided sampling, 6 clauses: finite I → native Fintype; finite probability support → PMF with hP; supportwise bound and b≥10 → explicit hb,hf; logarithmic size and n bound → explicit hI,hn; supported n-tuple → §2.16(c), derived from ApproximateNashEquilibria §3.1 on the finite support; simultaneous absolute error → the two signs in that same derivation. This exact statement elaborates in Suggested.lean. For b=10, ε=1/(2b²)=1/200 and n=10^8, 2nε²=5000>10+log 2; multiplication by 2b changes ε to 1/10 as required.

The unstatable headlines are not replaced by weaker scalar inequalities in Lean. Conversely, the statable sampling headline is present. The source development's carriers are not imported as if they were part of the pinned Tau Ceti. No missing downstream clause was found apart from R01's separate loss of generality in the flip interface.

Filed text: 17 sections compared; departures: R01.

| filed text in board issue 42165 | package location | disposition |
| --- | --- | --- |
| §1 | §1.1 and Conventions | Reworded; all sizes, air and room clauses retained. |
| §2 | §1.2 | Reworded; witness and factor 50 retained. |
| §3 | §1.3 and CATZeroSpaces addition | Reworded; supplied geometry cited, general addition carried; earlier F01 correction retained. |
| §4 | §1.4 | NOT CARRIED at full generality: extra finiteness restriction, R01. |
| §5 | §1.5 | Reworded; truncation, recursion and right walk retained. |
| §6 | §1.6 | Reworded; source smoothing retained beside the wide form. |
| §7 | §1.7 | Reworded; original dimension-one statement retained beside (a). |
| §8 | §1.8 | Reworded; file, mixed net, bills and charge theorem retained. |
| §9 | §2.9 | Reworded; slot, balanced pad, relabel and gate formulas retained. |
| §10 | §2.10 | Reworded; existing gap inequalities cited to SamplingFromExpandingNets §2.8, the same owner as filed. |
| §11 | §2.11 | Reworded; layout and all Good fields retained. |
| §12 | §2.12 | Reworded; all four stability clauses retained. |
| §13 | §2.13 | Reworded; weight/toll called potential/fare, with the same definitions and bounds. |
| §14 | §2.14 | Reworded; signal clauses and constants retained. |
| §15 | §2.15 | corrected: F02; the filed missing Good/run/time hypotheses remain repaired. |
| §16 | §2.16 | Reworded; both filed clauses retained, standard proof-route theorem promoted to explicit (c). |
| §17 | §2.17 | Reworded; complete Print and Raw predicates and all three conclusions retained. |

The T1 statuses and claims of closed source proofs are retained, rather than weakened to conjectures or conditional placeholders. Source file/declaration locators replace extraction-line citations without changing the cited work. The filed short supplier numbers resolve to their family's layer-qualified numbers; the new CATZeroSpaces section carries the filed addition rather than redirecting it to a different supplier. The filed end-goal chain remains in the opening Summary.

## Beyond the filed text

The package adds the explicit dimension-dependent forms §§1.3(f), 1.6(e), 1.7(a), 2.10(c), the native PMF acceptance signature for the standard sampling theorem already given in the filed route, and quantitative Checks of direction, dimension and the repaired Good hypothesis. Its scope and supplier descriptions identify the finite and residue versions separately. These additions were checked against their stated derivations; they do not replace the filed dimension-one targets. The CATZeroSpaces unit is the addition requested in filed §3.

## Not verifiable

The external OpenAI library was not executed or rebuilt. Its definitions, statement binders and closed proof text were available, but this review does not certify its entire axiom closure or the ultimate arithmetic theorems. This does not change the filed statuses. No cited source passage needed for this package was inaccessible. The missing pinned carriers prevent elaboration of the power law, charge, residue sampling and raw cube as native Tau Ceti statements; that limitation is correctly documented, and no artificial replacement was used.

Automatic checks set aside as false positives: the claimed need to depend on the open CATZeroSpaces revision for §1.4 is resolved by this package's own addition; only the numbering collision remains C01. The seven family-roadmap missing-text leads resolve to the earlier board designs named in the supplier table. No dependency or section-check error was set aside.

Source independence: 26 passages compared with 2 sources: the 17 section statements, four manuscript comparisons and five additional passages (the size conventions, §1.2's dyadic route, §1.6's propagation route, §2.15's permutation route and the sampling docstring). No copied nonmathematical prose, tables, figures or exercises was found. Largest share: OAI26lib, 17 of the 21 section-level source locator/comparison blocks. Its 30 source files and import structure were compared with the two layers; OAI26TSF's contents on printed p. 15 and §13.2's subsections were also read. The layers are organized around charge and raw cube, with the dependency chains §§1.2→1.7→1.8 and §§2.9→2.11→2.12→2.13→2.15→2.17 forcing the construction order; no expository chapter sequence is adopted. The formal library has files and imports rather than a prose table of contents.

Research link: OpenAI (2026), OAI26lib Current/Power, Current/Charge and Kayak/Raw, develops the flag-energy and cube constructions used by the extraction programme. OAI26TSF §13 and Theorem 13.5 connect that programme to the arithmetic finiteness argument. This connection is supported by the opened source texts and the README's stated chain of consumers.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by” the named formal developments, covers the unrefereed OpenAI collection's publication, authorship and fit tests. Power, charge, empirical sampling and raw cube are carried there. The subject is mathematics: metric inequalities and flags in length categories. Native finite sampling connects directly to Mathlib; the remaining carriers have named earlier roadmap owners.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "cd883185a2fa6d040a338fa295ce117e61d6940f", "job": "REV-PKG-ExtractionOfGaussianFlagsPartIII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
