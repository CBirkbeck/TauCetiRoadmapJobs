<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46346#issuecomment-8093481449 -->
Review (claude) of 282919d

Verdict: accepted

**Source independence:** 20 passages compared with 3 sources, none shared beyond an 8-word run naming a range; largest share OAI26lib, 15 of 26 locators in the layers; contents compared with OAI26lib (a set of files, no table of contents) and with Section 13 of OAI26TSF: independent.

**Research link:** OpenAI (2026), OAI26TSF Theorem 13.5 and Theorem 13.17, use extraction of Gaussian flags and joint selection towards finiteness of Tate–Shafarevich groups; OAI26BSD Definition 3.63 reuses the ray certificate. The roadmap states the formal variants (OAI26lib, Solver and SheetMusic). Rests on those texts, which I read, and on the README's Summary.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance here: all three headlines and the central notions are in OAI26lib (openai/math, commit 25d68c0), read file by file. Field: mathematics (hyperreal scales, modular lattices with dimension, Gaussian moments); the lowest rung rests on pinned Gaussian moments.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted. Both findings of the round-2 review are repaired: the negative control in the matrix-order Check of 1.1 now computes the expression it prints, and the residue-sum formula for repetitions in 1.1(c) carries the hypothesis that every count is G-moderate, as its formal source and its supplier require. All 14 sampled targets were read again against the formal library and the two manuscripts at their locators, and the statements, constants and Checks were recomputed; nothing false was found. There is one small correction (a Check of 2.3 that does not say which sectors are south and north) and no format note; it does not block.

## C01 — The third Check of 2.3 does not name south and north, and on the four sectors it lists the band clause on north fails as well as submodularity

In the Check "Submodularity is what makes (d) true" of 2.3 (`packages/ExtractionOfGaussianFlags/design/README.md`, line 156), a reader who takes the lattice to be the four sectors a ⊓ b, a, b, a ⊔ b must take north = a ⊔ b for a and b to be tight, and then val slack(north) = 1 is not G-tiny: a second clause of 2.3(a) fails, so the example no longer isolates submodularity. The Check is true once south and north are named outside the four. I checked this instance: in an object V of dimension 3 with two distinct lines U, W inside a plane P, take a = (⊥, U), b = (⊥, W), so a ⊓ b = (⊥, ⊥) and a ⊔ b = (⊥, P); put slack = 1 at (⊥, P) and 0 at every other sector, south = (⊥, ⊥) and north = (⊤, ⊤). Then val min(slack, 0) = 0 everywhere, slack(south) = slack(north) = 0, a and b are tight, a ⊔ b is not, and the only clause that fails is submodularity at (a, b): 0 + 1 ≤ 0 + 0 is false.

The smallest change is one clause in that Check: "with south = a ⊓ b and north a sector above a ⊔ b at which slack is 0". No statement of 2.3 changes.

## Verified sound

### The round-2 findings

| Round-2 finding | Repaired passage | Status |
| --- | --- | --- |
| F01 (P2): the negative control of the Check "Order of the entries" of 1.1 gave g·f, not f·g | Line 84 now reads "summing entry(f)(k, j)∘entry(g)(j, i), the rule with the roles of f and g exchanged, would give f·g = [[1, 0], [0, 0]]. Reversing only the order of the two factors in each term, Σ_j entry(f)(j, i)∘entry(g)(k, j), changes nothing here, scalars commuting: it gives g·f again." Recomputed below: all three values are right. | repaired |
| F02 (P2): the residue-sum formula over Reps(k) lacked the hypothesis that every k(i) is G-moderate | Line 70 now reads "and if every k(i) is G-moderate, Σ_p f(index p) = Σ_i res(k(i))·f(i) for legal f : I → R_G"; the route (line 74) says the sum "is defined because Reps(k) is then small" and uses "k(i) being G-moderate (HyperfiniteLengthCategoriesPartII §§1.2(d) and 2.6(b))"; a new Check (line 83) gives the excluded instance; the Dependencies of Layer 1 (line 124) add HyperfiniteLengthCategoriesPartII §§1.2 and 2.6; `design/plan.json` carries the hypothesis in the statement, the hypotheses, the API entry and a new test. The formal source agrees: in RankCircuits/Harp/Arity.lean, sum_reps takes `m : ∀ i, G.Mod (k i)` and installs small_reps from it, while hsum_reps has no such hypothesis. | repaired |

The repair report says it could not open Arity.lean; I read it (the operator's cache holds it, fetched from the same commit) and the repaired statement is exactly sum_reps. I looked for both patterns in the rest of the design. Order-sensitive negative controls: the spin witness of the Conventions, the width-bound Check of 2.3, the forwarding Check of 2.9, the endpoint convention of cells in 3.10 — each computes what it prints (table below). Sums over an index type whose smallness is conditional: Σ over I ⊔ J (1.1(c), I and J small), X^(Σ_i J_i) (1.1(d), J_i small over a small base, HyperfiniteLengthCategoriesPartII §4.12(a)), (O^I)^J (2.4, J × I small at both scales), Σ_i in the (stack) clause of 2.9(a) and in 3.12(b) (I small at G), the sum over tiles in 3.14(a) (Pitch² small at receipt ≤ G). All carry their smallness.

### Sources: the sampled targets

No locator is flagged as unverified by the author. All 14 sampled targets were checked. The manifest keys OAI26lib by one file (EllipticRank/XTR/Vertical.lean) and lists the others in its locator; I read all 36 files at commit 25d68c0 as text (nothing built). Paths are below lean/OAI/NumberTheory; ER = EllipticRank, RC = RankCircuits, X = ER/XTR, M = X/Music.

| Target | Files and declarations opened | What was compared, and the result |
| --- | --- | --- |
| 1.1 | ER/HX/Matrix.lean (pow … entry_comp_block, all 33 names of the locator); ER/HX/Biprod.lean (fork, powSum, powProd, powSigma, prodPow, repow with repow_symm and repow_trans, powSwap with powSwap_symm, powUnit); RC/Harp/Arity.lean (UnionObj … sum_reps) | matrix = pi of copi, "rows indexed by target"; entry = eval∘f∘single; eval_matrix needs `s.q.Small I`, as (b) says; entry_comp sums (g.entry k j).comp (f.entry j i); small_reps and sum_reps need every k(i) moderate, hsum_reps only internal finiteness of I. Agrees. |
| 1.2 | RC/Leaf/Normal.lean (owe, tail, tail_sq, owe_zero, tail_zero, owe_le_tail, tail_add, tail_le, tail_lip, tail_mono, owe_scale, tail_scale, tail_exp); RC/Leaf/NormalResidue.lean (howe … rtail_ui) | tail is the square root of the second hinge moment under `gaussianReal 0 1`; tail_scale needs 0 ≤ t; tail_exp is tail σ a ≤ exp(a + σ²); res_tail needs both arguments moderate; htail_ui needs 0 < b, σ ≼ b, 0 ≤ a, b ≺ a; rtail_ui the same with values. Agrees. |
| 2.3 | X/Vertical.lean (Band, Band.Tight, Vertical, Window, Window.obj, Window.Live) | Band: sl_nn, sl_inf_sup, ord, sl_south, sl_north. Vertical: coarse D ≤ G, fine G ≤ H, pass_legal on testable families of tight sectors, pass_inf, pass_sup, onto, unit_pos, bound (north.lo leak south.hi over unit, D-moderate), width for tight a ≤ b. Window: large is "not D-tiny". Live: a.lo ⊔ L.hi = up x. Agrees clause by clause. |
| 2.4 | X/BaseSpec.lean (Stack); X/Stack.lean (Sector.of_mono, of_epi, ksub, proj, proj_surjective, mono, epi, refl, iso, sector, power, sectors) | Stack asks I small at ledgerD and at G; power and sectors ask the same of the new index. Agrees. |
| 2.5 | X/BaseSpec.lean (ledgerD = QS 510000000, iterCap = SlackN 680000000, Recipient, Equipped); X/Input.lean (NoPort) | Equipped: ledgerD ≤ G, G < H, every doubly small I, V.IDC iterCap, every window. NoPort: dim O = 1, id + id injective, a clock with q moderate at ledgerD, v(ledgerD) ≼ at q, ¬Port. Agrees. |
| 2.6 | X/Cert.lean (Temp, tempZero, indicator, spin, sigma, Cert); X/Output.lean (accuracy, certRadius, lanes, Output); X/Sigma.lean (nn, bound, mild, lip_sq, stable); X/Lanes.lean (laneTest) | spin uses g.symm; sigma = √(log 2·Σ(v_i − w_i)²); the six fields zero, box, law, cov, keep_pos, keep_neg; Output asks 0 < V.dim and all cuts ok; laneTest computes the cardinality as exp(lanes·((|I| + 1)·log 2)) and bounds it by Cloud 689000000. Agrees. |
| 2.7 | X/FirstSpec.lean (locPrice, locTier, rowCap, LocStep, Produces, Writes, Carries, Fields); X/Located.lean (Located, ten fields); X/FlagTransfer.lean (lit, litLen, litBad, FlagTransfer); X/Bad.lean (apart, bad); X/Cross.lean (reval_cross, reval_imp) | LocStep.two: 100 ≤ i ≤ 509999900, QS i and Q (i+2). Produces bounds the menu's cardinality (not its logarithm) at locTier. Writes: n ≤ iterCap, 0 ≤ r, r G-moderate. Carries: Cloud 685000000, factor Q 0, every T in [locPrice, locTier]. reval_imp has the bound `(g i).val ≼ 1` at s. Agrees. |
| 2.8 | ER/Flux/Solver.lean (Solver); X/Main.lean (solver) | Solver quantifies over all G, H, signatures, C, E, O, P and says NoPort O → Equipped O P → Output P; solver is the term `fun n h => (h.fields n).output`. The README states it and leaves the proof to the later parts, as filed. Agrees. |
| 2.9 | ER/Flux/Template.lean (Template); ER/Desk/Concert.lean (precision = QS 502900000, Concert, Concert.Book); ER/Desk/Score.lean (receipt = SlackS 600000000, Forwards, Reads, SheetMusic) | Template: testable N, emit, penalty, legality, stack (I small at G, legal X and u, any isomorphism α), lift. Reads: legal u, 1 ≤ dim V, penalty ≤ dim V/100, any category at receipt, dim W = 1, legal y, Forwards. SheetMusic: receipt ≤ G. Agrees. |
| 3.10 | RC/Flags/Cell.lean; Steps.lean; Round.lean; Mesh.lean | Has i t is left < t ≤ right; choose_pick has the hypothesis f(ceil_u t) = f(t) for t inside s and t ≤ hi u; round_bounds needs d moderate; meshCount = max(⌈(b − a)/d⌉, 1); mesh_spec gives (a, b, min(b − a, d/2), d); mesh_card gives (b − a)/d + 2. Agrees. |
| 3.11 | M/Grid.lean (step, limit, price, halfGrid, grid, mesh, grid_zero, count, Key, note, find, note_range, finds, found, test_of_exp, Pad, play, round, …); M/Write.lean (Pitch, weight, Slot, level, Note, set, level_set, decode via ink, decode_grid, decode_cut, decode_zero, encode, emit, id_decode, choose, key_emit) | grid = line(−certRadius, step, halfGrid + halfGrid); find uses the natural floor clipped at count; ink has the three cases the README lists; decode is 0 for an illegal table; id_decode needs on-grid, zero at play v = 0 and legality. Agrees. |
| 3.12 | M/Audition.lean (queue, queue_card, permitted, ideal, hear, report, defect, charge, fine, test_le, fine_le, allowed); M/Stack.lean (put, write_put, emit_put, report_put, defect_put, charge_put, fine_put) | permitted, ideal, hear, report, defect and charge are as written; the charge subtracts dim V at every trial; fine is 0 for an illegal sheet. Agrees. |
| 3.13 | M/Tune.lean (shake_tail, Close, close_self, close_round, shake, shake_avg); M/Lift.lean (printed, printed_id, printed_good, printed_charge, printed_lift) | shake_tail: boxes S, both brackets, 0 ≤ D ≤ S, |a| ≤ S, |a − b| ≤ D, bound 40·S·D·mass; shake: 80·res certRadius·res step·dim V; printed_lift takes Output P. Agrees. |
| 3.14 | M/Echo.lean (both, portion, priceTag, hear_calc, cross_hear, cross_report); M/Read.lean (Plays, plays_of_fine, toBook, read); X/Music.lean (transcript, reads, sheet_music) | portion is the four-corner difference with `after` = the next grid point; priceTag as written; plays_of_fine needs legality, 0 < dim V and fine ≤ dim V/100; read needs dim W = 1 and Forwards; sheet_music is a closed term. Agrees. |

Manuscripts. In OAI26TSF the printed page numbers equal the page positions (running heads read at pp. 130, 348–352, 383). Section 7.3 begins on p. 130 (OAI26TSF line 6413); Section 13 on p. 348 (line 17357); Definition 13.2 and Definition 13.3 on p. 349 (lines 17394, 17413); Theorem 13.5 on p. 350 (line 17455); Definition 13.6 and Example 13.7 on p. 351 (lines 17500, 17524); Section 13.2 on p. 352 (line 17534), Section 13.2.9 running to p. 382 where Section 13.3 begins (line 19079); Theorem 13.17 on p. 383 (line 19114). The differences the README records were checked at those places: the seed bound H/(log d)^10 and the additive d^(−C) (lines 17468, 17473), units of e_5-moderate bit length (line 17457), the range "one through e_0.1" (line 17478), c = √(log 2) and the tolerance f^(−8) (lines 17423–17425), the mesh and f = Q(4) (lines 17415–17416). OAI26BSD Definition 3.63 is on printed p. 87 (OAI26BSD line 4263), with lists of ⌈d^0.000003⌉ packets (line 4265). All locators of the README and of `sources.toml` hold.

### Adversarial pass, with the values computed

φ(1) = 0.241971, Φ̄(1) = 0.158655. Finite-dimensional vector spaces test the lattice identities; the actual constants were checked symbolically against HyperfiniteLengthCategoriesPartII §5.14.

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| Conventions, spin | I = {1, 2, 3}, g: 1 ↦ 2 ↦ 3 ↦ 1, v = 1_({1}) | spin(g, v)_i = v_(g⁻¹ i) is 1 exactly at i = g(1) = 2; the other convention v_(g i) is 1 at i = 3 | true; none |
| Conventions, order of the scales | indices 100, 502900000, 503000000, 509999900; (C1)–(C4) against §5.14(a)–(d) | (C1) is "1 ≺ at Q_i of Q_j" of (b) with QS strictly increasing, (c); (C2) is "1 ≺ at Q_(K−1) of Slack_i", K − 1 = 509999999; (C3) is "1 ≺ at Slack_j of Slack_i" for i < j; (C4) the two Cloud clauses, i > 0 for the horizon; Slack_0 = Q_K with K = 510000000 | true; none |
| 1.1(b), Check on the order (repaired) | f = [[0, 1], [0, 0]], g = [[0, 0], [1, 0]], rows first | Σ_j g(k, j)f(j, i): only k = 2, j = 1, i = 2, so [[0, 0], [0, 1]] = g·f; Σ_j f(k, j)g(j, i): only k = 1, j = 2, i = 1, so [[1, 0], [0, 0]] = f·g; Σ_j f(j, i)g(k, j) = [[0, 0], [0, 1]] again | all three sentences true; none |
| 1.1(a), (d) | I = pt; I empty | pt: one entry m(∗, ∗), matrix(m) = single∘m∘eval; empty: product has ⊥ = ⊤, every sum over it is 0 | true; none |
| 1.1(c), moderate counts (repaired) | k = (2, 0, 1), f = (3, 5, −2); k ≡ 0; I = {i₀}, k = 3, f = 2 | 3 + 3 − 2 = 4 and 2·3 + 0·5 + 1·(−2) = 4; 0 = 0; 2 + 2 + 2 = 6 = res(3)·2 | true; none |
| 1.1(c), new Check | G = ⊥, I = pt, k(∗) = idx | internal cardinality idx exceeds every standard n, so Reps(k) is not small at ⊥ (moderate there means finite); residue sums are defined over small types only (§4.12(b)); right side res(idx)·f(∗) = 0 since res sends non-moderate elements to 0 (§2.6(b)); hsum side idx·a(∗) on both sides | the instance is excluded by the new hypothesis; none |
| 1.2(a), (d): values | (σ, a) = (1, 0), (2, 0), (0, 2), (1, −1) | owe(1, 0) = 1/√(2π) = 0.39894; tail(1, 0) = 1/√2 = 0.70711 ≤ 1 = |σ| + |a|; tail(2, 0)² = 4/2 = 2, so tail(2, 0) = 1.41421 = 2·0.70711; tail(0, 2) = 2 (the unrooted moment is 4); tail(1, −1)² = 2·0.158655 − 0.241971 = 0.075339, tail(1, −1) = 0.27448 | true; none |
| 1.2(a), exponential bound; 1.2(d), scaled bound | (1, 0); (1, −1) with b = 1; (0, 0) with b = 2 | 0.70711 ≤ e = 2.71828; 0.27448 ≤ exp(−1 + 1) = 1; 0 ≤ 2 | true; none |
| 1.2(c) | σ = b, a = b (a/b finite) | htail(b, −b) = b·0.27448, and 0.27448 is not infinitesimal | the hypothesis b ≺ a is needed, and is stated; none |
| 2.3, identity arrow | D ≤ G = H, slack(a) = dim a.hi − dim a.lo, pass(a) = a.lo, unit = 1 | slack(a ⊓ b) + slack(a ⊔ b) = slack(a) + slack(b) by modularity; tight sectors are (u, u); bound: D(⊤, ⊥) = dim O; width for (u, u) ≤ (w, w): dim w − dim u on the left, D(w, u) = dim w − dim(w ⊓ u) = dim w − dim u on the right; window object through((u, u), (w, w)) = (u, w), every subobject live through a = (up x, up x) | true; none |
| 2.3, width with the wrong ends | slack ≡ 0, pass(a) = a.hi, a = (⊥, ⊥), b = (⊥, ⊤) | dim pass(b) − dim pass(a) = dim V against D(b.lo, a.hi) = D(⊥, ⊥) = 0 | wrong model excluded; none |
| 2.3(d) and its Check | dim V = 3, lines U, W in a plane P, slack = 1 at (⊥, P), 0 elsewhere, south = (⊥, ⊥), north = (⊤, ⊤) | a = (⊥, U), b = (⊥, W) tight; submodularity asks 0 + 1 ≤ 0 + 0; with north = a ⊔ b instead, slack(north) = 1 | (d) true; the Check needs south and north named: C01 |
| 2.4 | dim O = 1, |I| = 3 | every sector of O³ has object of dimension hi − lo ≤ 3; an object of dimension 2·3 + 1 = 7 is no stack through I; O^pt ≅ O with the full sector | true; none |
| 2.5(b), (c) | 𝔽₂ and 𝔽₃ lines; G = H; q = Q_509999999; a clock of SamplingFromExpandingNets §1.1 | over 𝔽₂, id + id = 0, kernel of dimension 1; over 𝔽₃, 2 is invertible; G < G is false; v(ledgerD) ≼ at Q_509999999 fails by (C1); §1.1(a) there gives 1 ≺ at q of v(G), which with v(ledgerD) ≼ at q gives ledgerD < G, consistent with ledgerD ≤ G in equipment | true and mutually consistent; none |
| 2.6(a), (c) | I = {1, 2}, v = (1, 0), w = (0, 1); I = {1}; I empty; v = 1_I, w = 0 | √(2·log 2) = 1.17741; √(log 2) = 0.83255; empty sum gives σ = 0, the first alternative of (c); σ² = log 2·|I|, equality in (c) | true; none |
| 2.6(a), (law) | zero family at v = 1_({i}), w = 0, a = 0; diagonal v = w; dim V = 0 at a = 1; f > G | 0 against (log 2)/2 = 0.34657; max(res a, 0)² against max(a, 0)², G-tiny apart; 0 against 1; 0 against a² for a not G-moderate | zero family excluded; the two degenerate cases fail as the Check says; none |
| 2.6(d) | |I| = 1, n slots; the exponent | 2^(n·(1 + 1)) = 4ⁿ lanes; lanes·(|I| + 1)·log 2 ≤ 2·Slack_690000000·Q_503000000^k ≤ Slack_690000000² ≤ Slack_689000000 | true; none |
| 2.7(a) | i = 100, 509999900, 99; second index i + 1 | LocStep(QS_100, Q_102) and (QS_509999900, Q_509999902) hold; i = 99 fails 100 ≤ i; Q_101 ≠ Q_(100+2) | true; none |
| 2.7(d) | three lines of a plane | apart(ℓ₁, ℓ₂) = 0 + 2 − 2 = 0; apart(ℓ₁, ℓ₁) = 1 + 2 − 1 = 2; bad(ℓ₁, ℓ₂, ℓ₁, ℓ₃, ⊤) = 0 + 0 + (2 − 2) = 0; with ⊥ in place of ⊤: 2 − 1 = 1 | true; none |
| 2.7(g)(ii) | weights ε, 1; f = (1, 0); g = (res(1/ε), 0) | ∫f = ε ≺ 1; ∫g = ε·(1/ε) = 1, not ≺ 1 | the bound on g is needed, and is stated; none |
| 2.8 (headline) | dim O = 0; G = H; the hypotheses against the source | dim 0 ≠ 1, so NoPort fails; G < G false, so equipment fails; the statement is Solver word for word, with signatures arbitrary | not vacuous on degenerate data; none |
| 2.9(c) | two lines u ≠ u′ of a plane, y = (ℓ, ℓ) in a plane | normalised lengths 1/2 = 1/2 at (i, i); meet 0 against 1/2 at (i, j) | individual lengths do not suffice; none |
| 2.9(e) and 3.14(c)–(e) (headline) | dim V = 100, fine ≤ 1 | res(price)·|defect| − 100 ≤ 1 gives |defect|/100 ≤ 1.01/Q_502925000, precision-tiny by (C1) since 502900000 < 502925000; the book is at precision < receipt, so its (law) is in the admissible range f ≤ G | true; none |
| 3.10(a), (b) | s = {0, 1/2, 1}; s = {2} | cells 1/2 and 1, masses 1/2 + 1/2 = 1 − 0; t = 1/2 lies in (0, 1/2]; a one-point grain has no cell and the sum of masses is 0 = 2 − 2 | true; none |
| 3.10(d) | (a, b, d) = (0, 1, 3/10), (0, 1/5, 3/10), (0, 0, 3/10) | x = 10/3, n = 4, width 1/4 ∈ [3/20, 3/10], 5 ≤ 16/3 points; n = 1, width 1/5 ∈ [3/20, 3/10], 2 ≤ 8/3 points; n = 1, grain {0}, 1 ≤ 2 points; without the maximum with 1, n = 0 | true; none |
| 3.11(a), (b) | k = halfGrid, 2·halfGrid; x = 0, 1, 1/3, x < −limit | halfGrid·step = Q_508000000 = certRadius, so the points are 0 and certRadius; find(0) = count/2 with note 0; find(1) = count/2 + Q_508500000 with note 1; note(find(1/3)) = ⌊Q_508500000/3⌋·step ≤ 1/3 < that + step; find = 0, note = −limit | true; none |
| 3.11(c) | a sheet with X(round 0, l) = const_1 | decode∘encode returns the zero flag there (first case of the cut), and const_1 ≠ 0 | the vanishing hypothesis is needed, and is stated; none |
| 3.12(a) | |I| = 2, m = {1}; f ≠ id at trial (off, sew f, v, w) | queue = {1, sew(swap)}: 2 ≤ 1 + 2² = 5 ≤ exp(log 2 + 4) = 109.196; sew f ≠ 1 because it moves the packet 1_({i}) to 1_({f i}) | true; none |
| 3.12(b) | two factors of dimension 1, defects 1 and −1, price p; empty product | p·|1 − 1| − 2 = −2 ≤ (p − 1) + (p − 1); at a trial not permitted, −2 = −1 − 1; empty: 0 = 0 | true; none |
| 3.13(a) | X = c(S), Y = c(−S), a = S, X′ = shift(X, Δ), Y′ = shift(Y, −Δ), b = S + Δ; the route's constants | shift(X, a)_t = X_(t − a) raises scores (HyperfiniteLengthCategoriesPartIV §1.4(d)); (3S)²μ against (3S + 3Δ)²μ, difference (18SΔ + 9Δ²)μ ≤ 27SΔμ ≤ 40SΔμ; in the route p − q ≤ 3Δ ≤ 4Δ and max(p, 0) + max(q, 0) ≤ 3S + 6S = 9S ≤ 10S | true; none |
| 3.13(b)–(d) | exact match on a printed sheet | 80·Q_508000000/Q_508500000 is accuracy-tiny by (C1); Q_502925000 times an accuracy-tiny element is < 1; charge = p·0 − dim V ≤ 0; printed(F)(v, l) = 0 at play v = 0 because 0 lies on grid | true; none |
| 3.14(a) | dimension 1, X = const_x, Y = const_y on grid | both = [a ≤ x]·[b ≤ y]; portion = 1 − 0 − 0 + 0 at the tile (x, y), 0 elsewhere; hear(off, c) = (max(x + c, y) − y)² = max(x − y + c, 0)²; hear(on) = (x − y)² | true; none |
| Planned addition, hinge moments | Rademacher X, p = 1, 2; X = 2 constant, σ = 1, a = −1 | h_1(1, 0) = 1/2 ≤ h_2(1, 0) = 0.70711; h_p = 1 ≤ |σ|·‖X‖_p + |a| = 3; E e^(2σX) = e^(2σ²) for the Gaussian from `ProbabilityTheory.mgf_gaussianReal` at t = 2σ, v = 1 | true and general (any X with finite p-th moment); none |
| Planned addition, stop-loss of higher degree | N(0, 1) and Rademacher, n = 2, t = 0, 1; μ = δ₂ | both 1/2 at t = 0; 0.075339 against 0 at t = 1; Φ₂(t) = (2 − t)² for t < 2, Φ₂′(1) = −2 = −2·Φ₁(1) | every threshold is needed; the derivative rule holds; none |

Every constructed map names its source and target (entry(f)(j, i) : A_i → B_j, pass : sectors of V → Sub O, sel : triples → N, forwarding from Sub V to Sub W). No headline is quantified over data unrelated to the roadmap's objects, and no hypothesis contains its conclusion.

### Library declarations opened at the pins

Mathlib (pin 9a422c5b) and Tau Ceti (pin f98bd9c3), the revisions `design/plan.json` records.

- `Mathlib/Probability/Distributions/Gaussian/Real.lean`: `ProbabilityTheory.gaussianReal` (the variance is a nonnegative real, 0 gives a Dirac mass), `gaussianReal_map_neg`, `mgf_gaussianReal` (exp(μt + vt²/2)), `integral_id_gaussianReal`, `variance_id_gaussianReal`, `memLp_id_gaussianReal`.
- `Mathlib/MeasureTheory/Function/LpSeminorm/TriangleInequality.lean`: `MeasureTheory.eLpNorm_add_le` (needs 1 ≤ p). `Mathlib/MeasureTheory/Function/LpSeminorm/CompareExp.lean`: `MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le` (needs a probability measure).
- `Mathlib/Analysis/Complex/Exponential.lean`: `Real.add_one_le_exp`. `Mathlib/Data/Fintype/Lattice.lean`: `Finite.exists_max` (finite and nonempty; the alternative σ = 0 of 2.6(c) covers the empty index). `Mathlib/Data/Fintype/BigOperators.lean`: `Fintype.sum_sum_type`. `Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean`: `Finset.sum_sigma`.
- `Mathlib/CategoryTheory/Limits/Shapes/Biproducts.lean`: `CategoryTheory.Limits.biproduct.matrix`, `.components`, `.matrix_components`, `.components_matrix`. Mathlib indexes the source first and the roadmap the target first; the README only compares, and says so.
- `TauCeti/Probability/Distributions/Gaussian/Moments.lean`: `TauCeti.Probability.integral_abs_gaussianReal` (√(2v/π)), `TauCeti.Probability.integral_abs_sub_pow_gaussianReal`. `TauCeti/MeasureTheory/Integral/LayerCake.lean`: `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi` (hypothesis: the hinge is integrable).

Neither library has the hinge moments of a real random variable, a determination theorem for stop-loss transforms of degree above one, a ray certificate or a template; the search of the roadmaps on main and of the open roadmap heads for these objects returned nothing.

### Suppliers and the merge order

Cited sections were opened where they are now. Board designs (`packages/<Name>/design/README.md`): HyperfiniteLengthCategories §3.6(e) (std n < idx); HyperfiniteLengthCategoriesPartII §1.2 with its Check on the least scale, §2.6(a)–(b), §2.7(c)–(d), §4.12(a)–(b), §5.14(a)–(f); HyperfiniteLengthCategoriesPartIII §2.7 (the leakage D defined there with its first laws), §3.9(b)–(c), §4.15 and §4.17 with their Checks on the empty index; HyperfiniteLengthCategoriesPartIV §1.4(d) (shift(X, a)_t = X_(t − a)), §2.5, §3.9 (the next point above t, t + 1 if none); HyperfiniteLengthCategoriesPartVI §2.5(d), §2.7(a), §4.13(d)–(e), §4.14(a) (through(a, b) = (a.hi, b.lo ⊔ a.hi) and dim obj(through(a, b)) = D(b.lo, a.hi)). Open roadmap heads: SamplingFromExpandingNets §1.1 (clocks, q = 2^L) and §1.6(a)–(c) (variance ≤ 100·edge at ω; the sizes 2^50 ≤ h ≤ q, 2^40·s ≤ h); GlobalAndLocalRegisters §4.11 (depth completeness at D ∈ ℕˢ); MetricPoincareInequalities §1.1(a) (compared only). Main: StandardDistributions §1.10, Layer 1 ending at §1.12; StochasticOrders §4.1 (stop-loss form and antisymmetry on integrable laws), §4.5 Checks (the value 0.39894), Layer 4 ending at §4.5. Each states what the design uses of it.

The two planned additions were reviewed as statements. *Hinge moments of a real random variable* (StandardDistributions Layer 1, expected §1.13): any real random variable with a finite p-th moment, 1 ≤ p < ∞, not the Gaussian alone; the layer exists on main and holds the Gaussian moments it rests on; nothing states it already; the README lists it under StandardDistributions as a section the package adds. *Determination by stop-loss transforms of a higher degree* (StochasticOrders Layer 4, expected §4.7): any two laws with finite n-th moments; the layer exists on main and holds the degree-one statement it descends to; nothing states it already; the README lists it under StochasticOrders as a section the package adds. The README's remark that §4.6 is the section HyperfiniteLengthCategoriesPartVI adds holds: that design plans "Stop-loss comparison on a half-line or a window" at the end of the same layer, a different statement.

Dependency check:

```text
candidate: ExtractionOfGaussianFlags is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 802 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 05d8aeaa6179 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. Every *Needs:* line and every Dependencies paragraph was read: the citations of other roadmaps carry the roadmap's full name and a sign; no shorthand, no forward pointer and no open choice of route stands on them. The later parts of the family and the roadmaps that apply this one appear only under Downstream consumers and in comparisons.

Overlap: no other open pull request changes this roadmap, no cited id is dropped by an open revision, none is defined only by one, and main has no copy of it. The scopes of the five closest open roadmaps were read at their heads; the two other lists are empty.

Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, RestrictionSpacesOfStations, GlobalAndLocalRegisters, RestrictionSpacesOfStationsPartIII; clocks, nets and ports are owned by SamplingFromExpandingNets (§§1.1, 1.6) and depth completeness by GlobalAndLocalRegisters (§4.11), both cited here and not restated; nothing else shared.

### Principles, completeness and the organisation

No route-specific shortcut, no re-planned roadmap, no algorithm, no copied passage, no machine path and no process narrative in the README, the plan or the manifest. Every section has its hypotheses, a status, a locator and a *Needs:* line; each layer ends with Examples and Dependencies. The three layers are tools, statements and the proof of the test; Layer 2 needs 1.1 and 1.2, Layer 3 needs 2.6, 2.9 and 1.2, and inside Layer 3 the order 3.10 → 3.11 → 3.12 → 3.13 → 3.14 is forced by the *Needs:* lines. The formal library is a set of files with no table of contents, and the manuscript's Section 13 runs extraction, nine proof subsections, joint selection: the layers map onto neither.

### Headline theorems and padding

Headlines of the Summary: the extraction theorem (2.8), the stackable test (2.9(e), proved in 3.14(e)) and the Gaussian hinge moments (1.2). The first two need length categories at a scale, flags and legal families, which neither pinned library has; the README (Conventions, "Formal statements") plans to name them in the module docstring as not statable, with their carriers, and to state the third on `ProbabilityTheory.gaussianReal`. That plan is right at the pins. A design has no `Suggested.lean`, so there is no sorried theorem to probe, no `#check` to run and nothing to elaborate.

- Downstream use: the extraction theorem (2.8; the filed text's first headline and the input VerticalFluxReduction takes), 8 clauses: scales and length categories with signatures → HyperfiniteLengthCategoriesPartII §1.2, HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; recipient P → 2.5(a); dim O = 1 and id + id injective → 2.5(c); clock and failed port → SamplingFromExpandingNets §§1.1, 1.6 through 2.5(c); ledgerD ≤ G < H → 2.5(b); powers over doubly small types and vertical arrows → 1.1(a), 2.3(b); depth completeness at iterCap and windows with live cuts → GlobalAndLocalRegisters §4.11, 2.3(c); Output(P), ray certificates at accuracy with all cuts ok → 2.6(a)–(b).
- Downstream use: the stackable test (2.9(e); the hypothesis RestrictionToSynchronizedIntervals takes), 7 clauses: receipt ≤ G and any C → 2.9(e); concert → 2.9(b); template with (stack) and (lift) → 2.9(a), provided by 3.11(c), 3.12(b), 3.13(d); table with dim V ≥ 1 and penalty ≤ dim V/100 → 2.9(d), 3.12(a); forwarding through receipt → 2.9(c); target of dimension 1 at the scale receipt → 2.9(d), 3.14(b); book and legal selector → 2.6(a), 2.9(b), 3.14(c)–(d).
- Downstream use: Gaussian hinge moments (1.2; used by Parts V and VI of the family), 5 clauses: standard Gaussian → `ProbabilityTheory.gaussianReal`; owe and tail → 1.2; bounds, Lipschitz estimate, homogeneity, exponential bound → the planned StandardDistributions section with `ProbabilityTheory.mgf_gaussianReal` and `TauCeti.Probability.integral_abs_gaussianReal`; transfer and residues → HyperfiniteLengthCategories §2.5, HyperfiniteLengthCategoriesPartII §§2.6, 2.7; decay for a/b infinite → 1.2(c)–(d) with `Real.add_one_le_exp`.

### The filed text

The filed text (board issue 42163) has 14 numbered sections, with its scope, statuses, constants and sources. Each was set beside the design.

| Filed section | In the design | Result |
| --- | --- | --- |
| §1 | 1.1 | reworded; (c) carried as corrected: F02 of round 2 (the filed formula had no moderateness hypothesis; its formal source has it) |
| §2 | 1.2 and the StandardDistributions contract | reworded; the addition is carried with its statement and route, placed at the end of the layer of §1.10; 1.2(d) is added |
| §3 | 2.3 | reworded; (d) is added |
| §4 | 2.4 | reworded |
| §5 | 2.5 | reworded; differences (1)–(3), (5) carried |
| §6 | 2.6 and the StochasticOrders contract | reworded; six clauses, Output, (c), (d), the Remark and the addition carried; a second route by the layer-cake formula is added |
| §7 | 2.7 | reworded; (a)–(g) with every constant |
| §8 | 2.8 | same statement and status (stated here, proved in Part VI of the family) |
| §9 | 2.9 | reworded |
| §10 | 3.10 | reworded; the route's pointer to the levelwise comparison follows its owner to §2.5(f), a slip corrected in round 1 |
| §11 | 3.11 | reworded |
| §12 | 3.12 | reworded |
| §13 | 3.13 | reworded; constants 40 and 80 |
| §14 | 3.14 | reworded; the headline proved, status T1 |

The statuses are as filed ("proved in the collection's Lean development" where a declaration with a closed term exists; I saw the closed terms of solver and sheet_music). The end goal the filed text opens with (zeros of elliptic L-functions on the line, rank equal to order of vanishing, finiteness of Ш) is in the first sentence of the Summary. The citations of other roadmaps are those filed, at the ids the suppliers' designs give them.

Filed text: 14 sections compared; departures: none.

### Copyright and scope

Wording: the 14 statements at their locators and six further passages (the comparison of 1.1 with Mathlib's biproduct calculus, the comparison (4) of 2.3, the differences (1)–(3), (5) of 2.5, the differences (7)–(9) of 2.6, the comparison of 2.9 with Theorem 13.17, the route of 3.14) were set beside the sources. The formal library supplies field names and formulas, which the README states as mathematics in its own sentences. The closest passage is the comparison (4) of 2.3 against OAI26TSF lines 17478–17488: it condenses about 120 words into 40 and shares one run of 8 words (the range of the number of copies) and two of 4–5 words that are standard lattice vocabulary; that is a description of a hypothesis, not its wording. No table, figure or list of examples is taken over.

Source independence: 20 passages compared with 3 sources, none shared beyond an 8-word run naming a range; largest share OAI26lib, 15 of 26 locators in the layers; contents compared with OAI26lib (a set of files, no table of contents) and with Section 13 of OAI26TSF: independent.

Research link: OpenAI (2026), OAI26TSF Theorem 13.5 and Theorem 13.17, use extraction of Gaussian flags and joint selection towards finiteness of Tate–Shafarevich groups; OAI26BSD Definition 3.63 reuses the ray certificate. The roadmap states the formal variants (OAI26lib, Solver and SheetMusic). Rests on those texts, which I read, and on the README's Summary.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance here: all three headlines and the central notions are in OAI26lib (openai/math, commit 25d68c0), read file by file. Field: mathematics (hyperreal scales, modular lattices with dimension, Gaussian moments); the lowest rung rests on pinned Gaussian moments.

## Beyond the filed text

The design adds 1.2(d), 2.3(d), the Checks, the second route of the stop-loss addition, the witness of the order of the scales up to ledgerD, and the plan for the Lean file. Each was reviewed above; C01 concerns one added Check.

## Not verifiable

- Elaboration: not available (this lane does not elaborate). Nothing was built, and a design has no `Suggested.lean`.
- The formal library was read as text at commit 25d68c0, not rebuilt: "proved in the collection's Lean development" rests on the declarations and closed terms I read, not on a kernel check of mine.
- The later parts of the family, VerticalFluxReduction and RestrictionToSynchronizedIntervals exist on the board as filed texts only; their use of this roadmap was read from this roadmap's filed text, not from designs.
- Whether the hypotheses of the extraction theorem are jointly satisfiable (an object with no port that is equipped) is the content of the family's applications and cannot be tested at this stage.

Automatic checks set aside as false positives: the citation leads "no roadmap … on main or in an open pull request" for HyperfiniteLengthCategories and its Parts II, III, IV and VI (they are accepted designs on the board, read there); "StochasticOrders has no 4.7" (the planned addition of this design) and "has no 4.6" (the planned addition of HyperfiniteLengthCategoriesPartVI).

## Source issues

- none

## For the human reviewers

- Licence: `sources.toml` records the three texts as Apache-2.0 from the publisher's repository (openai/math, commit 25d68c0); the filed text says the LICENSE file's copyright placeholder is not filled in. I did not read the LICENSE file itself.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "282919dfbfdf140bf5d6ea1c4a7572b74bd91f06", "job": "REV-DESIGN-ExtractionOfGaussianFlags~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
