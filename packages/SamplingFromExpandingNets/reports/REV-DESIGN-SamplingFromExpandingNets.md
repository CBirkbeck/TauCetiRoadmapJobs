<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45069#issuecomment-8073715481 -->
Review (claude) of 8da92bc

Verdict: needs_changes

**Source independence:** 13 passages compared with 2 sources (9 Comparison paragraphs against OAI26TSF at pp. 294–296, 301 and 346; 4 definitions against the docstrings of OAI26lib SAM/Port.lean, SAM/Clock.lean, SAM/Zig.lean and SAM/Supply.lean), none shared beyond three consecutive words; largest share OAI26lib, 36 of 49 locators; contents compared with OAI26lib (the file list of its folder SAM, which has no order of its own) and with the section list of OAI26TSF §§11.1–11.2 and §12.4: independent (several files per section, SAM/Rig.lean split over 1.3–1.5, and the order of the layers is forced by the needs lines 2.8 → 1.2, 3.16 → 2.8 and 2.11, 3.18 → 2.10, 2.14 and 3.17, 4.21 → 1.7, 4.19 and 4.20).

**Research link:** the sections state, in the form of the formal library of OpenAI (2026), the expanding nets, consensus and synchrony behind the sampling theorem of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026), Theorem 11.6; README Summary and OAI26TSF §11.1. Layer 2 parallels the metric Poincaré calculus of MetricPoincareInequalities.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for the supply theorem, synchrony and the tile inequality, which OAI26lib carries (SAM/Supply.lean `Port.supply`, SAM/Sync.lean `synchrony`, SAM/Zig.lean `bound`, opened; no `sorry` in the 30 cited files). Field: mathematics. No refereed source is cited.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "An invariant subset" of 1.6 claims non-expansion whenever the density w is neither 0 nor 1, and a net with a fixed point refutes it

   A reader takes from this Check that an expanding net can have no proper invariant internal subset once dim V is not negligible, which is false, and an implementer who turns the Check into a test would be asked to prove a false statement. The witness family of the Check has variance 2·w(1 − w)·dim V, and the Check concludes from "w is neither 0 nor 1 and dim V is not ≺_d 1" that this is not ≺_d 1. But G.R has nonzero elements that are ≺_d 1: by 1.1(a), 1 ≺_d res M, so w = 1/res M is neither 0 nor 1 and w(1 − w)·dim V ≺_d 1 for dim V = 1.

   The instance: I = [M], J = [M − 1], and p(j) fixes 0 and translates the other M − 1 vertices cyclically by j. W = {0} is a nonempty proper invariant internal subset with w = 1/res M. For every legal F within [0, 1], with S the sum of d(F(i), F(i′))² over i, i′ ≠ 0, edge(p, F) = S/(M(M − 1)) (as j runs, p(j)(i) runs once through the vertices other than 0), and variance(F) ≤ S/M² + 2(M − 1)·dim V/M² ≤ edge(p, F) + 2·dim V/res M, by 2.8(d). For dim V = 1 the last term is ≺_d 1, so p expands on V at d, while dim V = 1 is not ≺_d 1. The Check's own family on this net has variance 2·(1/res M)(1 − 1/res M) ≺_d 1 and proves nothing.

   The smallest change, in the last sentence of the third Check of 1.6 (line 343): replace "when w is neither 0 nor 1 and dim V is not ≺_d 1" by "when w(1 − w)·dim V is not ≺_d 1". On the instance above the repaired sentence makes no claim, and for w = 1/2 it gives the intended non-expansion (variance dim V/2, as in the second Check).

**Summary.** The design carries all twenty-one filed sections and the two filed additions faithfully, and its arithmetic, its Checks and its source locators hold up under recomputation, with one exception: a Check added in 1.6 asserts a non-expansion that fails on an explicit net, so changes are needed (one finding, P2, repaired by one clause). There are five small corrections (supplier citations by numbers no heading of the suppliers carries, two incomplete needs lines, one locator name, one consumer sentence, one hypothesis of the Summary) and one format note. The five suppliers of the HyperfiniteLengthCategories family are submitted designs that are not yet in the merge order; that is reported to the human reviewers and is not a finding.

Source independence: 13 passages compared with 2 sources (9 Comparison paragraphs against OAI26TSF at pp. 294–296, 301 and 346; 4 definitions against the docstrings of OAI26lib SAM/Port.lean, SAM/Clock.lean, SAM/Zig.lean and SAM/Supply.lean), none shared beyond three consecutive words; largest share OAI26lib, 36 of 49 locators; contents compared with OAI26lib (the file list of its folder SAM, which has no order of its own) and with the section list of OAI26TSF §§11.1–11.2 and §12.4: independent (several files per section, SAM/Rig.lean split over 1.3–1.5, and the order of the layers is forced by the needs lines 2.8 → 1.2, 3.16 → 2.8 and 2.11, 3.18 → 2.10, 2.14 and 3.17, 4.21 → 1.7, 4.19 and 4.20).

Research link: the sections state, in the form of the formal library of OpenAI (2026), the expanding nets, consensus and synchrony behind the sampling theorem of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026), Theorem 11.6; README Summary and OAI26TSF §11.1. Layer 2 parallels the metric Poincaré calculus of MetricPoincareInequalities.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for the supply theorem, synchrony and the tile inequality, which OAI26lib carries (SAM/Supply.lean `Port.supply`, SAM/Sync.lean `synchrony`, SAM/Zig.lean `bound`, opened; no `sorry` in the 30 cited files). Field: mathematics. No refereed source is cited.

## C01 — The citations of HyperfiniteLengthCategories and its Parts III, IV and VI use section numbers that no heading of those roadmaps carries

The Conventions (lines 47–50) say that these four are cited "by the section numbers under which the family cites them" and that only Part II numbers its section N as L.N. All five now have design texts on the board, and all five number their sections L.N: the base has 2.5, 3.6, 3.7, 3.8, 4.9 and 4.10; Part III has 3.9, 3.12, 4.15–4.17, 5.18 and 5.19; Part IV has 1.2, 1.4, 2.6, 3.8–3.11; Part VI has 3.10, 4.12 and 4.13. Each of them still accepts the short form in its own Conventions, and I resolved every cited section there (the list is under "Verified sound"), so nothing stated is unsupported; but a needs line is read by the heading id, and those designs' own consumer lines already name this roadmap's uses by the L.N ids.

Rewrite the citations and the Conventions sentence to the heading ids: HyperfiniteLengthCategories §§5, 6, 7, 8, 9, 10 become §§2.5, 3.6, 3.7, 3.8, 4.9, 4.10; HyperfiniteLengthCategoriesPartIII §§9, 12, 15, 16, 17, 18, 19 become §§3.9, 3.12, 4.15, 4.16, 4.17, 5.18, 5.19; HyperfiniteLengthCategoriesPartIV §§2, 4, 6, 8, 9, 10, 11 become §§1.2, 1.4, 2.6, 3.8, 3.9, 3.10, 3.11; HyperfiniteLengthCategoriesPartVI §§10, 12, 13 become §§3.10, 4.12, 4.13. The same change applies to the `suppliers` and `prerequisites` entries of the plan. The filed citations are followed to the ids those texts now have; none is re-pointed.

## C02 — The needs lines of 2.8, 2.9 and 4.19 omit sections their statements use

2.8 states inequalities for variance(F), and 2.9 for a net p, edge(p, ·) and variance; all three are defined in 1.6(a), which neither needs line lists (2.8 lists 1.2 only, 2.9 lists 1.2 and 2.8), so 1.6 is not reachable from them and a schedule may place them before it. 4.19 defines jump_n(a) ∈ HPerm([n]) and uses that [N] is small, but lists neither HyperfiniteLengthCategoriesPartII §5.14 nor §4.12. Add 1.6 to the needs lines of 2.8 and 2.9, and HyperfiniteLengthCategoriesPartII §§4.12 and 5.14 to that of 4.19, with the Dependencies paragraphs and the plan's prerequisites; no cycle arises, since 1.6 needs no section of this roadmap.

## C03 — The Locator line of 2.13 names a declaration the file does not have

SAM/Unroll.lean has no `game_top`; the last clause of 2.13(b) is its `game_full` (OAI26lib, that file, line 252 of the worker's extraction), and the clause on endomorphisms is `game_stable` (line 236), which the Locator line does not name. Replace game_top by game_full and add game_stable. The other 148 declaration names on the Locator lines were found in their files.

## C04 — "Downstream consumers" says that SamplingFromExpandingNetsPartII uses the λ = 1 clause of the Layer 2 addition, and that design only compares it

In the design of SamplingFromExpandingNetsPartII the clause appears in the Comparison paragraph of its twist inequality (1.5), whose proof is the collection's own; no needs line there cites it. In the first bullet of "Downstream consumers" (lines 1154–1155) and in the `consumers` entry of the plan, write "and compares its 1.5 with the λ = 1 clause".

## C05 — The Summary's statement of synchrony leaves out that the index type is small

The headline bullet speaks of "a legal family of maps" f_i and of the sum over i, which 1.7(b)–(c) define only for a small I. Add "indexed by a small type I" in the Synchrony bullet (line 24), so that the Summary states the theorem with the hypotheses of 1.7(c) and 4.21.

## N01 — Three Checks hold only for dim V > 0 and do not say so

The Check "The term a·d(X, Z)² is needed" of 2.8 ("which is false"), the Check "A price" of 2.11 ("< 0", "> 0") and the last sentence of the Check "A score" of 2.15 ("is not Lipschitz") assume dim V > 0; one clause each would say it.

## Verified sound

**Adversarial table** (sampled targets, headline theorems, and the target of R01).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 clocks | g = 2; x = L in the chain; res off the moderate elements | g = 2: S = q², so S ≼_q 1; N > Mⁿ and N ≤ v(G)^k give v(G) > M^(n/k); d = 0 would make s_d = 2 and ≺_d = ≺ | both Checks true; chain of (a) holds | none |
| 1.2 balanced maps, refresh, bits | [3] → [2]; the read/write pair of the Check; [N], [2^q], [2^(q²)] | averages 1/3 against 1/2; second law fails at i = 2, sides 1/3 and 0; bits L·g³ ≤ L⁴ ≤ q, q, q² (q² ≼ q fails) | true | none |
| 1.3 beats, screens, readers | w(a) = (−1)^a; X = 0; A empty; two labels with equal coordinates | w(N/2) = id as N/2 is even; ⊤ = ⊥ forces X = 0; equal coordinates differ by 0 ≤ 1/P, so the states agree at every time | definitions exclude each wrong model | none |
| 1.4 rigs and lasers | loss terms; p = 0 | dim X − dim W ≥ 0 and a dimension ≥ 0, so h ≥ 0; freq ≥ 0 = p | true | none |
| 1.6 nets, expansion | one vertex; identity net on Bit; swap net on Bit; the net with a fixed point of R01 | 0 = 0; variance dim V/2, edge 0; variance d²/2, edge d²; variance ≤ edge + 2·dim V/res M | first two Checks true, third false | R01 |
| 1.7 properties | I = {j}; num(i) = num(j), f_i = −f_j; phase(1, 0, 2), phase(0, 1, 2), phase(1, 1, 2) | equality; every echo 0; 2, 4, 6 | true; statement equals `Sampling` and `Synchrony` of SAM/Spec.lean, hypothesis by hypothesis | none |
| 2.8 one round | X, Y, Z = const_0, const_(1/2), const_1; swap on (const_0, const_1); the product bound | D ≤ D/4 + D + D/4, and D ≤ D/2 without the middle term; variance D/2, gap D, new variance 0 = D/2 − D/2; z² ≤ x² + a·z² + y²/a rederived from z ≤ x + y | true | N01 |
| 2.9 lazy walks, gossip laws | refresh of entry s; identity seeds; stroll_1 | step s contributes (f(w) + f(p(j)w))/2; both sides f(i); one stopping time 0 | (a), (i)–(iv) rederived; hypotheses equal `Wind.compare`, `Wind.range_drop` | C02 |
| 2.10 telescoping, decay | f(i) = res(min(i, M))/res M at n = M; a = 1/2, n = 3; m = 0 in (b) | steps 1/res M ≺_d 1, f(M) − f(0) = 1; 1/8 = res(a³)·f(0); 1 ≼ 1 | true; n ≼_q 1 is needed | none |
| 2.11 embeddings, prices | f = id; swap and identity nets on (const_0, const_1) | feed(F, id, 0)_t = F_t ⊔ 0_t = F_t; prices D/2 − 100·D and D/2 | true | N01 |
| 2.12 marks | m = 1; constant marks; k > 2m in (b) | cuts ⊤, W, ⊥ on t ≤ 0, 0 < t ≤ 1, t > 1; flag const_1; l = k − m, term A(k − m) ⊓ B(m) = ⊤ | true | none |
| 2.15 consensus | mild rate; r² against the variance; S_i = −d(·, Z_i) | 1 − 1/(2·10⁶) from variance − edge/2 and edge ≥ (variance − η)/10⁶; r² ≤ avg variance by three uses of (avg f)² ≤ avg f²; CN bound gives ((d(X, Z) + d(Y, Z))/2)² | (b), (d) rederived; hypotheses equal `decouple` of SAM/Decouple.lean | N01 |
| 3.16 tiles (headline) | the computed tile | variance 6/16·D = 3D/8; land D/4; swap D/2; turn D/2; edge of the move D/4 + D/8 = 3D/8; 12·600 + 2 = 7,202; 7,202·100 = 720,200 | (a)–(d) and both Checks true; equals `bound` of SAM/Zig.lean | none |
| 3.17 powering | the arithmetic of (a); 8·10⁶ as lower bound | V₀ ≤ 24R̄ + V₀/2 + 16Ē_s, so V₀ − 100Ē_s ≤ 48R̄ − 68Ē_s; with 8·10⁶ only 8·10⁶·Ē ≤ 2V₀ | true; equals `block_discount` | none |
| 3.18 towers, supply (headline) | window sizes; tickets; h₀ = 2^50, n = 3·2^50; the Example of Layer 3 | 1 + 2(2^i − 1) = 2^(i+1) − 1; 25 + (s + 3)·2^25 ≤ h₀/2^15 + h₀/2^23; h = 2 and 3h₀ ≤ 7h₀; 12·(−99.5D/2) = −597D and 4·10⁶·3D/8 = 1,500,000D | true; minimality gives h₀(2^h − 1) < 2n + h₀; equals `Climb.expands`, `Port.supply` | none |
| 4.19 transform of a beat | a = N; N = 6 with (−1)^a; N = 4 with J² = −1; a = 2^e·o | N copies of id; Σ = 6·id; 1 + J − 1 − J = 0, 1 − 1 + 1 − 1 = 0; s·a = N/2 + N·(o − 1)/2 | true | C02 |
| 4.20 short convolutions | one tap; T = N with δ = 1; the lost lanes | res(T)·dim f(U) ≤ res(N)·dim f(U); encode(N) = 0; 2L·g² ≤ L·g³ − n·L | true; equals `bound_dim`, `leading` | none |
| 4.21 synchrony (headline) | a = b = 0, n = 1, m = 2, z = 1; the identity of phases in general | −4 + 4 + 1 = 1 = 0 + 0 + 1; (a − 2nz)m + (b + z)m² + zn² = am + bm² + z(m − n)² | true | none |
| Layer 1 addition to SamplingAndDiscreteFourierAnalysis | N = 1; N = 2 on ℤ and on ℤ/2; N = 6, ζ = −1 | (i) vacuous, 𝓕𝓕 = 1; image {m ≡ n mod 2}, transform of the constant 1 is 0; Φ_6(−1) = 3, Σ = 6 | (i)–(iv) and Checks true; `ZMod.dft` has the kernel stdAddChar(−(j·k)) | none |
| Layer 2 addition | λ = 1, T = 2, N = 3; s^p − s; cyclic N = T = 2; N = 6, v = −1; no taps; N = 1 | rank 2 = T·1; A(λ) = 0, ρ = 1; rank 1 < 2; dim 4 against R(z) = 0; 0 ≤ 0; equality | (i)–(v) and Checks true | none |

**Library declarations opened at the pin.** `tendsto_pow_const_div_const_pow_of_one_lt` (`Mathlib/Analysis/SpecificLimits/Normed.lean`), `Fintype.equivOfCardEq` (`Mathlib/Data/Fintype/EquivFin.lean`), `one_add_mul_le_pow` (`Mathlib/Algebra/Order/Ring/Pow.lean`, hypothesis −2 ≤ a), `ZMod.dft` and `ZMod.dft_dft` (`Mathlib/Analysis/Fourier/ZMod.lean`, values in a complex vector space only), `Polynomial.prod_cyclotomic_eq_X_pow_sub_one` (over a commutative ring, n > 0) and `Polynomial.cyclotomic.dvd_X_pow_sub_one` (`Mathlib/RingTheory/Polynomial/Cyclotomic/Basic.lean`), `Polynomial.eq_zero_of_degree_lt_of_eval_finset_eq_zero` (`Mathlib/LinearAlgebra/Lagrange.lean`), `Polynomial.card_roots'` (`Mathlib/Algebra/Polynomial/Roots.lean`), `LinearMap.finrank_range_add_finrank_ker` (`Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`): all ten exist as cited.

**Sources.** All 15 sampled targets were checked. OAI26TSF: §11.1.1 (p. 294; constants, e_j, 2 invertible, |X| ≤ 10, item (1)), Definitions 11.3 and 11.4 and (11.1) (p. 295), the rank hypothesis and Theorem 11.6 (p. 296), Definition 11.11 with t = ⌈1000K²WL⌉, the factor 1 − 1/(2K²) and the Lipschitz constant 50 (pp. 300–301), Theorem 12.9 (p. 338), §12.4.2 (p. 341) and the paragraph on p. 346: each read at its locator, page numbers read from the running heads, and each Comparison paragraph agrees with the text. OAI26lib: the 30 cited files of SAM were read in the worker's cache; 148 of the 149 declaration names on the Locator lines exist (C03); the definitions Clock, Fast, Net, variance, edge, Expands, Port, Sampling, phaseShift, echo, Synchrony, Site, Supply, Tile, Key, move, air, land, swap, turn, sky, Mild, rate and Wind, and the theorems decay, decay_mod, decay_gap, drop, compare, range_drop, decouple, mild_decay, cost, split, leak, bound, block_discount, expands, Port.supply, bound_dim and leading were compared with the README hypothesis by hypothesis and agree.

**Suppliers.** Every family citation was resolved in the design texts submitted on the board: HyperfiniteLengthCategoriesPartII 1.1(b) (sums of ≤ₐ, products with c ≥ 0, c ≼ 1), 1.2(d)–(e), 2.6(b), 2.7(d), 3.8(e) (maxima on nonempty testable types), 4.12(a) and (d), 4.13(e) (exact ascent and descent for moderate n), 5.14(f); HyperfiniteLengthCategoriesPartIII 3.9(c), 3.12(c), 4.15, 4.16, 4.17(d), 5.18(d)–(e), 5.19(b)–(c); HyperfiniteLengthCategoriesPartIV 1.2, 1.4(a) and (d) (shift(X, a)_t = X_(t−a)), 3.10(c), 3.11(d) (feed(X, f, Y)_t = f(X_t) ⊔ Y_t); HyperfiniteLengthCategoriesPartVI 3.10(b), 4.12(d), 4.13(a)–(b); HyperfiniteLengthCategories 2.4–4.12 by heading. Each states what is used, with hypotheses that cover the use. The compared sections of MetricPoincareInequalities (at its open head: 1.1, 1.3(a), 2.4, 2.5(a)–(c), 2.6(b), (c), (f), 2.7(b)–(d), 3.8(c)–(d), 3.9(c)(iii), 4.11(c), 4.12, and the Conventions on Cesàro averages and ordered fields), of ExpanderConstructions (2.2, 3.1, 3.2, 4.1), of SamplingAndDiscreteFourierAnalysis (Conventions, 1.1, 1.2, 2.1, Layers 1 and 2 under the headings the plan names) and of ConvolutionLayersAdjointsAndSpectra (2.1) exist on main or at the open head and say what the Comparison paragraphs attribute to them.

**Planned additions.** Both `gaps` entries name SamplingAndDiscreteFourierAnalysis, which is on main, and layers it has; the README lists both under that supplier as sections the package adds and cites them by layer and description. Each is stated for general data (an endomorphism of an abelian group killed by Φ_N; linear maps of finite-dimensional spaces, then modules of finite length). I found no statement of either in Mathlib at the pin (`ZMod.dft` is for complex vector spaces; no orthogonality for endomorphisms), in Tau Ceti, or in the roadmaps on main (searched by object: convolutions with operator coefficients, block circulant matrices, Fourier inversion with values in an abelian group).

**Dependency check.** `candidate: SamplingFromExpandingNets is not in the merge order yet; checked as if placed after MetricPoincareInequalities` and `depcheck: 137 roadmaps, 668 edges, 0 problem(s)`: no UPWARD or CYCLE line. **Section check.** 71 lines, all of the form `UNRESOLVED: … no roadmap has that name`, for HyperfiniteLengthCategories (12), HyperfiniteLengthCategoriesPartII (24), HyperfiniteLengthCategoriesPartIII (22), HyperfiniteLengthCategoriesPartIV (9) and HyperfiniteLengthCategoriesPartVI (4); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The plan's prerequisites equal the README's needs lines target by target, so no supplier is kept off them.

Overlap check: read MetricPoincareInequalities, PressureLawsAndTaggedPacketsPartII, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartVI, ActivationOfProjectedProducts; nothing shared (MetricPoincareInequalities owns Poincaré inequalities on finite state spaces and names this roadmap as the one that states gossip on flags over hyperfinite types and compares; the other four share no object).

Downstream use: the sampling property 1.7(a), which SamplingFromExpandingNetsPartII proves (plan `consumers`), 9 clauses: fast clock → 1.1; Port(c, V) → 1.6(c); dim V ≼_d 1 → HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartII 1.1; I, D internally finite of cardinality 2^s ≼_q 1 → HyperfiniteLengthCategories 3.6; P and ε → HyperfiniteLengthCategoriesPartII 1.1 and 2.6; [q^a] small → HyperfiniteLengthCategoriesPartII 2.7(d); menu with q^a rows → 1.5(b); solves → 1.5(c), with rig and laser → 1.4, reads → 1.3(c), run_k and ker f = ⊥ → 1.5(a) and HyperfiniteLengthCategoriesPartIII 3.12, 4.15; the order of the quantifiers (menu before k, X, Z, rig, p, h, f, b) → 1.7(a), as in `Sampling` of SAM/Spec.lean.

Downstream use: the supply theorem 3.18(e) (filed Scope), 5 clauses: fast clock → 1.1; Port → 1.6(c); slim A and tiny J → 1.2(c); site with an expanding net → 3.18(e), 1.6(b); balanced I →ᵢ A → 1.2(a).

Downstream use: synchrony 4.21 (filed Scope; ObstructionToMixingPartIII), 7 clauses: beats u, v → 1.3(a); small I → HyperfiniteLengthCategoriesPartII 2.7(d); num injective with values ≼_q 1 → 1.7(c); legal f locking u to v → 1.3(a); u-stable U with dim U ≼_d 1 → 1.3(a); echo → 1.7(b); the average over [N] × [N] → HyperfiniteLengthCategoriesPartII 4.12(d).

Filed text: 21 sections and 2 additions compared (word by word against 1.1–4.21 and the two sections under the supplier contract, with the Scope, the statuses, the notation paragraph, "Why it matters" and "Known sources"); departures: none. Statuses are as filed (definitions for §§3–7, T1 elsewhere, "proved in the collection's Lean development" at §18(e) and §21); expansion "at d ∈ G.R" is stated at ω ∈ G.R, the same generality; the comparisons with MetricPoincareInequalities, SamplingAndDiscreteFourierAnalysis, ConvolutionLayersAdjointsAndSpectra and ExpanderConstructions moved from the filed Needs lines to Comparison paragraphs with every citation kept; the filed random tests of §16 and §20 are carried as exact computed instances. R01 concerns a Check the design added, not a filed statement.

## Not verifiable

- That every theorem of 1.1–4.21 "is proved there by a declaration with a closed proof term" (Conventions, "Reading the sources"): I read the statements and found no `sorry` in the 30 files, but nothing was built in this lane.
- This lane does not elaborate Lean; a design has no `Suggested.lean`, and the plan's proposed names were not tested.
- The texts of HyperfiniteLengthCategories and its Parts II, III, IV and VI are designs under review and may change; the citations were resolved against them as they stand today.
- Ownership against open pull requests was checked through the roadmaps' search and the five closest roadmaps, not by reading every open head.

## Source issues

- none

## For the human reviewers

- Order: the five suppliers HyperfiniteLengthCategories and its Parts II, III, IV and VI are submitted designs, not in the merge order; the dependency check placed this roadmap after MetricPoincareInequalities only. The intake must place it after all five.
- Scope: the two sections planned for SamplingAndDiscreteFourierAnalysis cite no source (filed "Known sources": written by the filer, with routes); OAI26lib carries only the collection's form of them (SAM/Tone.lean, SAM/Fourier.lean, SAM/Lead.lean, SAM/Augment.lean).
- Licence: both sources are unrefereed, machine-written texts of one repository under Apache-2.0 whose copyright placeholder is not filled in (filed "Licence class of the sources"); `sources.toml` records them as `author-page`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8da92bcac776aa62daaa6c55ecbf7d84b27be00a", "job": "REV-DESIGN-SamplingFromExpandingNets", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
