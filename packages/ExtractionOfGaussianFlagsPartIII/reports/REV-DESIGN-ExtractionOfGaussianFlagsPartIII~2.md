<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46408#issuecomment-8093651712 -->
Review (claude) of 5b0532e

Verdict: accepted

**Source independence:** 30 passages compared with 2 sources, none shared; largest share OAI26lib, 17 of 22 locator blocks; contents compared with OAI26TSF §13 and with the module tree of OAI26lib: independent, the two-layer split being forced by the dependencies on 1.8.

**Research link:** the charge and the raw cube are the first two steps of the collection's formal proof of the extraction theorem for Gaussian flags (OpenAI 2026, OAI26TSF Theorem 13.5 and §13.2), which that preprint uses for finiteness of Tate–Shafarevich groups; rests on the README's scope paragraph, OAI26TSF §13 and OAI26lib Kayak/Raw.lean.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried", meets the published-mathematics, personal-mathematics and importance tests for the unrefereed OpenAI formal development, whose declarations power_law, charge and raw (openai/math at 25d68c0, opened here) carry the three headlines. Field: mathematics (metric inequalities for flags, finite sampling). No cited author matches the submitter.

**Summary.** The design is accepted: the three findings and the small correction of the first round are repaired, and the adversarial pass over the repaired passages, the 15 sampled sections, the two unsampled sections (2.10, 2.15) and the three headlines found no false or unsupported statement. All 17 sections were compared with their declarations in the 30 cited files of the formal library, and every supplier citation was resolved at the supplier's present text, including the two parent designs the first round could not open. There is one small correction and one format note, neither blocking.

## C01 — The Conventions say that all four added clauses have constants that grow with dim V, but 1.7(a) keeps the constants of 1.7.

In the numbering paragraph of the Conventions (line 19), the clauses 1.3(f), 1.6(e), 1.7(a) and 2.10(c) are described together as stating "for every object, with constants that grow with dim V" the estimates of the clauses beside them. That is true of 1.3(f), 1.6(e) and 2.10(c), whose coefficients are (1 + dim V)·ε and 2(1 + dim V)·ε. It is not true of 1.7(a), which says "the same holds without the hypothesis dim V = 1": its conclusion is still res(n)·edge(g, X) ≤ 100·variance(X), and the route absorbs the dimension into the choice ε = W/(5000·(1 + dim V)·N), so that the error terms are again 84W/10000 and 12W/10000. A reader who takes the sentence at its word would look in 1.7(a) for a constant depending on dim V and find none.

The smallest change is to the sentence: for instance "the first four state for every object the estimates that the clauses beside them state for dim V = 1, the first, second and fourth with constants that grow with dim V".

## N01 — Three statements compared from the manuscript stand one page after the page given for their subsection.

The comparison lines of 1.8, 2.13 and 2.14 give the first page of the subsection: §13.2.2 (p. 354) and §13.2.3 (p. 356). The walk of a uniform number of steps below k^50, its truncation and the matchings are on printed p. 356 (OAI26TSF lines 17742–17758); the cost bounds of generators and refreshes, the telescoping over retirements and the lower bound of order V/k for one refresh are on printed p. 357 (OAI26TSF lines 17799–17800, 17804–17834 and 17823). The locators are right as locators of the subsections; "pp. 354–356" and "pp. 356–358" would take a reader to the sentences.

## Verified sound

### The first round's findings, one by one

- **F01 (P1), repaired.** 1.3(f) now reads: "Without the hypothesis dim V = 1, the third and fourth claims of (a) and the second claim of (b) hold with (1 + dim V)·ε in place of 2ε and 2(1 + dim V)·ε in place of 4ε. […] The second claim of (a) keeps its hypothesis dim V = 1; for every object, flags within [0, 1] have e(x, y) ≤ dim V instead (SamplingFromExpandingNets §2.8(d))." The route of 1.6(e) now names "1.3(f) in place of the fourth claim of 1.3(a) and the second claim of 1.3(b)". Recomputed below.
- **F02 (P2), repaired.** 2.15 now has, before (b): "For (b) and (c), let Y be good for (f, X, r); in (b), let j ∈ Time and w be a stream, and Y_j(S) the family z ↦ Y_j(w, S, z) over World, as in 2.12." The plan's target 2.15 lists the same three hypotheses. The source has them: Kayak/Spread.lean opens `namespace Good` with `variable (h : Good f X r Y)` and `include h`, and cost_move takes `(i : Time) (w)`.
- **F03 (P2), repaired.** The Summary's power law now begins "for every length n with 1 ≤ n ≤ iterCap (the length up to which the gossip property runs midpoint recursions) that is moderate at the scale G, and every net g whose n-step lazy walk fits the room", the hypotheses of 1.7 and of power_law in Current/Power.lean (`(p : (1:ℝˢ) ≤ n) (m : G.Mod n) (hn : n ≤ iterCap)`).
- **C01, applied.** The paragraph on formal statements now says the Lean file states only 2.16(c), "which supports the raw cube theorem and is not a headline of its own", and that the permutation facts behind 2.9(b) and 2.15(a) are README statements only.

The repaired patterns were looked for in the rest of the text. *A generalisation that silently drops a hypothesis:* 1.6(e), 1.7(a) and 2.10(c) use only the estimates that 1.3(f) generalises (table below); the one residue of the old wording is C01. *A section using an object with no hypothesis in scope:* 2.10, 2.12, 2.13, 2.14, 2.17(a)–(b) each open with their charge or good run, and 1.2–1.8 and 2.9, 2.11, 2.16 state their testability, smallness and range hypotheses where the source's `variable` blocks have them (for example `[G.Small U]` in cost_flip and cost_mask against "If U is small at G" in 1.4(b); `[Testable (Toss n)]` in walk_mean against "if Toss_n is testable" in 1.5(c)). *A Summary statement shorter than its layer statement:* the charge theorem and the raw cube theorem of the Summary carry ledgerD ≤ G, no port and the gossip property, the hypotheses of 1.8(b) and 2.17(c).

### Sources: the seeded sample

All 15 sampled sections, and 2.10 and 2.15 as well, were compared with the declarations they name, read in full (statement, section variables and proof) at commit 25d68c0. No file among the 30 contains `sorry`, `axiom` or `admit`. No locator is flagged as unverified in the manifest.

| Section | Declarations opened (OAI26lib, under EllipticRank/XTR) | Outcome |
| --- | --- | --- |
| 1.1 | Current/Air.lean: Air, Air.log, the five instances, pen, Breeze, lift_small; Current/Kit.lean: vertex_size, gen_size, route_size, room; Current/Room.lean: Room | Air is `HFinite` with `hcard I ≤ 2^n`, n root-moderate; room has the one hypothesis `ledgerD.v ≼ₐ[q] 1`; the three cardinalities are as stated |
| 1.2 | Current/Room.lean: avg_lift, dyad, surj, Room.witness | I, J testable and nonempty; conclusion `¬ variance F ≤ₐ[c.d] 50 * edge g F`; the factor 2 comes from `hcard J ≤ 2 * hcard I` |
| 1.3 | Current/Energy.lean: e_via, e_unit, perturb, step_one, variance_via, variance_step; Current/Action.lean: cost_inv, cost_comp, cost_enflo, cost_sections, cost_shift | e_unit, perturb, step_one and variance_step stand under `include dim`; variance_via and the Action lemmas do not; cost_sections asks `[G.Small J]` |
| 1.4 | Current/Flip.lean: ren_column, ren_mul, single_rename, cost_single, cost_flip, cost_mask, cost_all; Current/Grain.lean: grain_mean, flatten, grain_total | constants 6, 4, 4 and 4·res(chunks) as stated; cost_all asks only that S is everything |
| 1.5 | Current/Mask.lean: route, peek, wipe, wipe_idem, wipe_step, peek_step, refresh; Current/Cycle.lean: walk, walk_succ, walk_wipe, walk_mean, power, power_eq | walk multiplies the new step on the right (`p * …`); route asks X(m 0 i) within [0, 1], as 1.5(b) does |
| 1.6 | Current/Fall.lean: Trail, install, fall, unfold_trail, lag | Trail carries `dim : V.dim = 1`; unfold_trail and lag ask `G.Mod n` |
| 1.7 | Current/Power.lean: edge_nonneg, power_law | ε = W/(10000·N), weight N + 20·res(min(t, n)), and the hypotheses 1 ≤ n, n G-moderate, n ≤ iterCap |
| 1.8 | Current/Split.lean: toss, toss_cost, File, gen, split; Current/Charge.lean: Charge, bills, root_le_ledger, charge | the ten fields of Charge are the clauses of the definition; split under `[Breeze G]` |
| 2.9 | Kayak/Slot.lean: extend, position, slot, relabel; Kayak/Pad.lean: pad, pad_balanced, act, pad_reads, pad_relabel, pad_gate | relabel's domain predicate `i ∈ T → p⁻¹ i ∈ S` is the set p(S) ∪ (Col ∖ T) of the route |
| 2.10 | Kayak/Means.lean: via, compose, cost_via, young, via_soft, gap, gap_step; Kayak/Initial.lean: flip_link, joint, tariff, pad_compare, pad_file | gap_step's order of arguments is that of the midpoint bound |
| 2.11 | Kayak/Board.lean: span, off, past, bulk, left, rhs, blocks, blocks_card; Kayak/Run.lean: fee, Good, blank, blank_sq, blank_join, play | the reading clause of Good is `(i ∈ deck → i ∈ S) → x r i = x' r i`, as written |
| 2.12 | Kayak/Stable.lean: dust, stability, renamed, gated, nested | t ≤ rounds in all four; bounds b + δ, 3δ, 2δ, 3δ + 8·res‖T ∖ S‖·2^80·r |
| 2.13 | Kayak/Road.lean: road, clear_road, road_congr, road_step, road_fresh, road_toss, mean_toss; Kayak/Drift.lean: bill, weight, steps, toll, fresh, drift, pair_from, diam, drift_avg | drift_avg asks S, T ⊆ deck and gives r/res(β)^45 |
| 2.14 | Kayak/Signal.lean: act_cost, still, near, loud, signal | loud is strict (`r/100 <`); signal asks bulk ⊆ S, i ∈ deck, i ∈ S, i ∉ T |
| 2.15 | Kayak/Shift.lean: Core.shift, shift, Shape, Shape.shift; Kayak/Spread.lean: cost_move, gap_move, collect, collect_avg | Good in scope of cost_move, gap_move, collect and collect_avg |
| 2.16 | Empirical.lean: FProb.empirical (finite form), Scale.empirical (residue form); Kayak/Freeze.lean: freeze | finite form: `10 ≤ b`, bound on the support, `log (Nat.card I) ≤ b`, `b^8 ≤ n`, points in the support; freeze returns the seven clauses of 2.16(b) |
| 2.17 | Kayak/Mix.lean: splice, sp_balanced, shortRead, compatible, Print, vp, render; Kayak/Focus.lean: Focus, Focus.pure, Focus.mono, Local, Local.sewFocus, Focus.compatible; Kayak/Raw.lean: mist, Raw, print_pair, print_signal, print_growth, print_gate, print_perm, as_shape, print_rect, printed, raw | the twelve fields of Raw are the clauses of "raw"; raw has the hypotheses ledgerD ≤ G, Gossip V, NoPort V and returns Stack V W ∧ Raw f Z r |

The manuscript's locators were read on the printed pages: Section 13 begins on p. 348 (OAI26TSF line 17357), Theorem 13.5 is on p. 350 (line 17455), §13.2.2 and Definition 13.10 on p. 354 (lines 17673, 17676), §13.2.3 on p. 356 (line 17761), §13.2.4 on p. 358 (line 17868), and the Euclidean model and the claims (1)–(2) of §13.2.4 on pp. 358–359 (lines 17880–17891). What the Comparison lines say of the manuscript (swaps, additions over 𝔽₂ and a list of gates; a walk of a uniform number of steps below k^50; truncation and matchings; barycentres of h terminal flags) is there; see N01 for the pages.

### Adversarial pass

Values are computed with dim V = 1 and constant flags unless a row says otherwise; d(const_a, const_b)² = (a − b)²·dim V, the convention of HyperfiniteLengthCategoriesPartVI §4.13 that the Checks of ExtractionOfGaussianFlagsPartII §4.15 also use.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, Γ and ren | (x, y) = (const_0, const_1); three columns, p = (0 1 2) | Γ(x, y, y, x) = 1 + 0 + 1 + 0 − 1 − 1 = 0; Γ(x, y, x, y) = 4 − 0 − 0 = 4. A 1 in column 0 goes to column p(0) = 1; the other reading puts it in p⁻¹(0) = 2 | order and direction pinned | none |
| 1.1(b)–(c) | n = ℓ; n = 2^20·ℓ | 2 + cols² + cols ≤ cols⁵; h = β^100·2^60·β^1000·β^500 = 2^60·β^1600; s ≤ 4·β^500·β^1100 = 4β^1600, so 2^40·s ≤ 2^42·β^1600 = h/2^18. At 2^20·ℓ: s ≥ (β^500 + 1)·2^20·β^1100 > 2^20·β^1600, 2^40·s > h | room holds at ℓ, fails at 2^20·ℓ | none |
| 1.1(a), Check | \|I\|ₕ = 2^(Slack_1) | 2^(Slack_1) ≤ exp(Slack_1) = Cloud_1, below the horizon; Slack_1 exceeds every standard power of β = Slack_700000000 (PartII §5.14(d), 1 < 700000000) | testable without air | none |
| 1.2 | J of 3 points, K = [4], indicator of a singleton fibre | avg_J = 1/3, avg_K = 1/4; 1/3 ≤ 2·(1/4) = 1/2 and 1/3 > 1/4 | factor 2, hence 50 from 100 | none |
| 1.3(a), claims 3 and 4 | a = d(x, y) ≤ 1, b = d(z, w), a − b ≤ ε; a = 1, b = 1 − ε | a² − b² = (a − b)(a + b) ≤ 2a·max(a − b, 0) ≤ 2ε; at a = 1, b = 1 − ε: 2ε − ε² ≤ 2ε | holds, sharp to first order | none |
| 1.3(b), step | X = (const_0, const_1), g the swap, exact midpoints | variance(X) = (0 + 1 + 1 + 0)/4 = 1/2, E_X(g) = 1, variance(Y) = 0 = 1/2 − 1/2 | equality | none |
| 1.3(c) | X = (const_0, const_1, const_2), g = (0 1), h = (1 2) | E(g) = E(h) = 2/3; gh is 0 ↦ 1 ↦ 2 ↦ 0, E(gh) = (1 + 1 + 4)/3 = 2 > 4/3, and 2 ≤ 8/3. With commuting involutions the six averages of quadGap(X_i, X_(g i), X_(gh i), X_(h i)) are E(g), E(h), E(g), E(h), E(gh), E(gh) | commutation needed; claim 2 survives | none |
| 1.3(f), repaired | dim V = 4: x = z = const_0, y = const_1, w = const_(1/2); and x = y = z = const_0, w = const_1 | first: ε = d(y, w) = 1, e(x, y) − e(z, w) = 4 − 1 = 3 > 2ε = 2, and 3 ≤ (1 + 4)·1 = 5. Second: ε = 2, 0 − 4 = −4 ≤ 10. Unit bound: e(const_0, const_1) = 4 > 1 and = dim V. 2√D ≤ 1 + D at D = 0, 1, 4: 0 ≤ 1, 2 ≤ 2, 4 ≤ 5 | the repaired clause is true; the unit bound is rightly left out | none |
| 1.4(c), (a) | one bit, U and R singletons | variance = e(X_0, X_1)/2 = (E(1) + E(swap))/2. E(ABA⁻¹) ≤ 2E(AB) + 2E(A) ≤ 6E(A) + 4E(B) | agree | none |
| 1.5(a), (c) | J = Bit, n = 1, f(x, j) = [x_0 = j]; g(x_0) = (0 1), g(x_1) = (1 2), both coins true | avg_x f(x, x_0) = 1 against 1/2. rw(2) = g(x_0)∘g(x_1) sends 2 ↦ 1 ↦ 0; the left-composed walk sends 2 ↦ 2 ↦ 1 | truncation hypothesis needed; direction pinned | none |
| 1.6(b)–(e) | identity net; wide coefficients at dim V = 1 and 4 | identity net: Y = X, every error 0, (d) reads variance ≤ 4·variance + 12·res(n)·ε. Wide: 2(1 + D)ε, res(n)(1 + D)ε, res(n)(1 + D)ε give 4ε, 2res(n)ε, 2res(n)ε at D = 1 and 10ε, 5res(n)ε, 5res(n)ε at D = 4 | (e) specialises to (b)–(d) | none |
| 1.7 and 1.7(a) (headline) | general N ≥ 1; n = 1; constant weight | step: 20T ≤ N·E/5 + W/50; −u(t + 1)·E/2 ≤ −N·E/2; 4ε·21N = 84W/10000; total increment ≤ (0.02 + 0.0084)·W ≤ W. End: 21N·T(n) ≤ 2NW; 4·(2/21) + 6/50 + 12/10000 = 0.502152… < 1. n = 1: u(0) = 1, u(1) = 21. Constant weight: 4 + 0.12 + 0.0012 > 1. Wide: 2(1 + D)·ε·21N = 42W/5000 and 6N(1 + D)ε = 6W/5000, the same two numbers | contradiction as claimed; (a) has the constants of 1.7 | C01 |
| Summary, power law (repaired) | singleton seeds, n = 2·iterCap, h = 2^40·n, s = n | \|Seeds_n\|ₕ = 2^n ≤ 2^s and 2^40·s = h, so the room's inequalities hold with n/iterCap = 2 | the restored hypothesis is not implied by the room | none |
| 1.8(a)–(b) (headline) | energies a, b, c constant on the three kinds of move; p = 100r/res(cols)^10 | avg = a/2 + b/4 + c/4. A_ren ≤ 2p, A_gate ≤ 4p, A_flip ≤ 4p; flips: 6·8p + 4·(4·res(chunks)·4p) = 48p + 64·res(chunks)·p ≤ 200·res(chunks)·p. Bills: 800/res(cols)² ≤ 1; 400/res(cols) ≤ 1; 20000·2^60 ≤ 2^80 since 20000 ≤ 1048576. With ℓ = cols^10 the gate bill is 400·r/res(cols)⁸ | all three bounds hold; ℓ = cols^11 is needed | none |
| 2.9(b), Checks | four columns, S = {0}, T = {1}, p = (0 1), σ_S = 1, σ_T = (0 1) | pad_S(x, y) = (x_0, y_1, y_2, y_3); pad_T(ren(p)x, y) = (y_1, x_0, y_2, y_3) = ren(p) of the former. With σ_T = 1 (σ_T(1) = 1 ≥ \|T\|, no slot permutation) column 0 is y_0, absent from pad_S(x, y) | slot condition excludes the wrong model | none |
| 2.10, midpoint bound and (c) | (x, y, z, w) = (0, 1, 0, 1) and (0, 0, 1, 1), ε = 0 | first: D(a, b) = 0, right side (1 + 1)/2 − 4/4 = 0. Second: Γ = 0 + 1 + 0 + 1 − 1 − 1 = 0, right side 0. Identity used: quadGap(x, y, w, z) + quadGap(x, y, z, w) = 2e(x, y) + 2e(w, z). (c): third claim of 1.3(f) with total error 2ε gives (1 + D)·2ε | sharp; sign and order right | none |
| 2.10, soft comparison | x = z = const_0, y = const_1, w = const_(1+s), t = 1/s | left 2s + s²; right s(2 + 2s + s²) + s = 3s + 2s² + s³ | holds | none |
| 2.11 | off(t) = short + 2·short·t | left(t, k) ⊆ [off t, off t + short), right(t, k) ⊆ [off t + short, off t + 2·short), both inside past(t + 1) ∖ past(t); off(rounds) = β³ + 2β^53 ≤ β^100; (0, 0) ∈ Lengths gives empty blocks | disjointness and budget hold | none |
| 2.12 | rounds = β^50, φ = r/res(β)^1000 | res(rounds)·4φ = 4r/res(β)^950 ≤ r/res(β)^800 = δ; (b) 2δ + δ, (c) δ + δ, (d) 2δ + 8·res‖T ∖ S‖·2^80·r + δ | as stated | none |
| 2.13(a)–(c) | exponents of res(β) | per term: (D(x, y) + D(w, z))/2 − bill/4 + 4φ with x = Y_j(S ∪ C ∪ L), w = Y_j(S ∪ C ∪ R). (b): 2(3δ + 8c) + 2(3δ + 8c) = 12δ + 32c. (c): pot(0) ≤ 12δ + 2^85·res(β)³·r ≤ res(β)⁴·r; 4r/res(β)^46 + 16r/res(β)^1000 ≤ r/res(β)^45 | as stated | none |
| 2.14(c)–(d) | constants; T = S | 2·(4/100 + 6/1000) = 0.092, plus 2^81·res(β³ + 2β^53)/res(cols) ≤ 0.02: 0.112 < 1. (r/100 − 6r/10000)/24 = 0.000391…·r ≥ r/100000. For T = S the left side is 0 | i ∉ T needed | none |
| 2.15(b), repaired, and its new Check | Y_t(w, U, z) = const_1 if U = {u}, const_0 otherwise; j = 0, p = (u v) | D(Y_0({u}), Y_0(∅)) = 1, D(Y_0({v}), Y_0(∅)) = 0, difference 1; a charge has res(cols)·r = variance(X) ≤ 1, so r/res(cols) ≤ 1/res(cols)² < 1. For a good run 2.10(a) gives D(Y_0({u}), Y_0({v})∘act(ren p)) ≤ 2δ + 8·res(0)·2^80·r = 2δ < 1, and here it is 1 | false without the run, true with it; the Check is true | none |
| 2.15(b)–(c), constants | t = res(cols)⁴; x = res(β) ≥ 10 | 2·res(cols)²·r/res(cols)⁴ + res(cols)⁴·6δ = 2r/res(cols)² + 6r/res(cols)⁴ ≤ r/res(cols); (x³ + 1)²/x^45 + 6/x^100 ≤ 4/x^39 + 6/x^100 ≤ 1/x^38 | as stated | none |
| 2.16(c) | b = 10, n = 10⁸; I empty; P uniform on {0, 1}, f = j, sample all ones | ε = 1/200, 2nε² = 5000 = b⁴/2 > log 2 + 10 ≈ 10.693; for b ≥ 10, b⁴/2 ≥ 500b > log 2 + b. I empty: log 0 = 0 and nothing to prove beyond a sample in the support. All ones: signed errors −1/2 and +1/2, the second above 1/b. One-sided bound times 2b: 2b·(1/(2b²)) = 1/b | derivation from the cited sampling theorem is complete | none |
| 2.16(b) | two samples, F_0 = (const_0, const_0), F_1 = (const_0, const_1) | e(Y_0, Y_1) = 0 + 1 = 1, dim W = 2, quotient 1/2 = avg_k e | normalisation by dim W right | none |
| 2.17 (headline) | Rect({u, v}, {v}, ∅, {u}); orthonormal cube; exponents | at u the second alternative of Rect holds (u ∈ a ⟺ u ∈ e, u ∈ c ⟺ u ∈ b), at v the first; shape S = a ∩ d = {u}, T = {v} ∖ {v} = ∅, A = {v}, B = ∅ gives back the four masks. Gap 1 + 1 + 1 + 1 − 2 − 2 = 0; for ({u}, {v}, {u}, {v}) it is 8. Signal r/100000 − δ ≥ r/10⁶; growth 13δ + 2^85·res‖S‖·r ≤ 2^100·r·(res‖S‖ + 1); gate 3δ, renaming 4δ, rectangles r/res(β)^38 + 6δ, all ≤ r/res(β)^37 | as stated | none |
| Planned CATZeroSpaces section | unit square with the two coordinate flips; (0 1), (1 2) on {0, 1, 2} ⊂ ℝ; D ≡ 1 | sum of the quadrilateral inequality at (x, gx, ghx, hx): diagonals \|S\|·E(gh) and \|S\|·E(hg⁻¹) = \|S\|·E(gh⁻¹), sides \|S\|·(E(g) + E(h) + E(g) + E(h)). Square: E(g) = E(h) = 1, E(gh) = 2, equality in (ii) and (iii). Non-commuting: 2 > 4/3. D ≡ 1: 2 ≤ 4 holds and E(1) = 1 > 0 | (i)–(v) true; k = 0 needs the zero diagonal | none |

### Duplication, ownership and suppliers

Library declarations opened at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c, the pins of the plan's baseline): `Equiv.Perm.exists_extending_pair` (`Mathlib/Logic/Equiv/Fintype.lean`; finite domain, two injective maps into any type), `Nat.card_prod` and `Nat.card_fun` (`Mathlib/SetTheory/Cardinal/Finite.lean`), `Fintype.card_finset` (`Mathlib/Data/Fintype/Powerset.lean`), `Nat.card_perm` (`Mathlib/Data/Finite/Perm.lean`), `Nat.factorial_le_pow` (`Mathlib/Data/Nat/Factorial/Basic.lean`), `Equiv.sum_comp` (the additive form of `Equiv.prod_comp`, `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`), `Finset.expect` (`Mathlib/Algebra/BigOperators/Expect.lean`). The pinned Tau Ceti has neither the k-uniform sampling theorem nor an averaged quadrilateral inequality, so 2.16(c) and the planned section restate nothing the libraries have. The recalled inequalities of 1.3(a) and 2.10 are cited to SamplingFromExpandingNets §2.8 and not restated.

Supplier citations, each resolved at the text named:

| Supplier | Read at | Sections and what was confirmed |
| --- | --- | --- |
| HyperfiniteLengthCategories | its accepted design on the board | §§2.5, 3.6, 3.8, 4.9–4.12 exist with the cited subjects |
| HyperfiniteLengthCategoriesPartII | its accepted design on the board | §1.1(b); §1.2(d), (e); §2.6(b), (c); §2.7(b), (d); §3.8(c); §4.10(b); §4.11(c), (d); §4.12(a)–(d); §4.13(d) (exact subadditive form at F = G), (e); §5.14(a) (log 2 ≤ 1), (c) (v(QS_i) equivalent to Q_i), (d) (Slack_0 = Q_K, 1 ≺_(Slack_j) Slack_i for i < j, Cloud_i below the horizon for i > 0), (f). (S1) and (S2) follow as written |
| HyperfiniteLengthCategoriesPartIII | its accepted design on the board | §§2.4, 3.9, 4.15; §4.17(d), dim Π_i A_i = Σ_i dim A_i over a small type |
| HyperfiniteLengthCategoriesPartIV | its accepted design on the board | §§1.2–1.4 |
| HyperfiniteLengthCategoriesPartVI | its accepted design on the board | §3.10; §4.11(b); §4.13(a)–(e): the two-pair bound, d(mid(X, Z), mid(Y, W))² ≤ quadGap(X, Y, Z, W)/4, Rect with its two alternatives, pure and preserves, as the contract quotes them |
| SamplingFromExpandingNets | head of its open pull request | §1.1(a) (1 ≺ d); §1.2(a), (b); §1.6(a)–(c) (Port asks \|J\|ₕ = 2^s exactly, which is why 1.2 pads); §2.8, display, (a), (c), (d); §2.9 (walk applied in increasing order, so composed on the left) |
| ExtractionOfGaussianFlags | its design at the head of its board submission (282919d) | Conventions (ledgerD = QS_510000000, iterCap = Slack_680000000); §2.4(b), W^J for J small at ledgerD and at G; §2.5(c), the definition the contract quotes; §2.7(f), §2.8, §2.9(d), §3.12 for the scope and the disambiguations |
| ExtractionOfGaussianFlagsPartII | its design at the head of its board submission (f12ce81) | §1.2(d), the propagation rule word for word in substance; §4.15(c) Gossip, (d) its proof for stacks of an equipped object; §2.3 tolls |
| ApproximateNashEquilibria | main | §3.1: finite J, values in [0, 1], strict log\|J\| < 2kε², support condition, one-sided bound |
| CATZeroSpaces | main; §1.4 at the head of the open revision by ArithmeticTensorProductFormulaPartV | §1.3 states Reshetnyak's inequality and the quadrilateral characterisation in a CAT(0) pseudometric space; main's Layer 1 is "three definitions of CAT(0)" with §§1.1–1.3; §1.4 there is the real-valued translation case, clause (iv) |
| MetricPoincareInequalities (compared only) | head of its open pull request | §2.5(b), §2.6(b), §2.7(a), §3.9(c)(iv) with the constants 16 and 3 |

The planned addition, reviewed as a statement: its supplier CATZeroSpaces is on main; Layer 1 is the layer of the quadrilateral inequality it averages; its hypotheses (a linearly ordered field, a finite nonempty set, a symmetric function with the quadrilateral inequality, commuting permutations) are those a text on the subject would use and none is special to flags; no roadmap, Mathlib or Tau Ceti states it (the only neighbour, §1.4 of the open revision, is its clause (iv) over ℝ); the README lists it under `### From TauCetiRoadmap.CATZeroSpaces` as a section the roadmap adds, without committing to an id. The design of HyperfiniteLengthCategoriesPartVI plans another section at the end of the same layer (metrics with values in an ordered field, which derives the quadrilateral inequality from CN points); the two do not overlap, and the ids are given when the units are written. The route of 1.3(c)–(d) proves the residue-average form directly from quadGap ≥ 0, as the filed text says, and the planned section is its finite general form.

Nothing in the overlap report needs a change: no other open pull request changes this roadmap, none drops an id it cites, and CATZeroSpaces §1.4 is cited with the revision that defines it named in the contract and at 1.3. ExtractionOfGaussianFlagsPartIV, at the head of its board submission, cites this roadmap at §§1.1, 1.1(a), 1.4, 1.8, 2.9, 2.10, 2.11, 2.15(a), 2.16(a), 2.17 and 2.17(c), all of which exist here with those subjects. Neither parent cites this roadmap in a *Needs:* line, so there is no cycle.

Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, MetricPoincareInequalities, GlobalAndLocalRegisters, RestrictionSpacesOfStations (the two other lists are empty); clocks, nets, ports, decks and the left-composed lazy walk are owned by SamplingFromExpandingNets and cited; midpoint rounds and Jensen along walks for finite state spaces are owned by MetricPoincareInequalities and compared only; nothing else is shared.

Dependency check:

```text
candidate: ExtractionOfGaussianFlagsPartIII is not in the merge order yet; checked as if placed after SamplingFromExpandingNets (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 800 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 05d8aeaa6179 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 17 *Needs:* lines and both Dependencies paragraphs were read against the routes: every cross-roadmap list is written with the full name and `§`/`§§`, and each route's inputs appear in its section's line of the Dependencies. The plan declares one `gaps` entry, and the one `gap:` prerequisite (on 1.3) names it.

### Completeness, headlines and downstream use

Every section has its hypotheses, a status, a locator and a *Needs:* line; every Check was evaluated (values in the table) and each distinguishes a wrong variant. The text has no LaTeX, no process residue and no machine path. A design has no `Suggested.lean`: nothing was elaborated or probed. The three headlines (1.7, 1.8(b), 2.17(c)) are not statable at the pins, since scales, length categories at a scale, flags, nets, ports, stacks and the gossip property exist in neither pinned library; the README says so and names the carriers. The one statement planned for the Lean file, 2.16(c), is over finite types, is not closed by one tactic (the sampling theorem it rests on is not in the pinned Tau Ceti), and is presented as support, not as a headline.

Downstream use: the raw cube theorem 2.17(c), which ExtractionOfGaussianFlagsPartIV starts from, 12 clauses: ledgerD ≤ G → ExtractionOfGaussianFlags Conventions; Gossip(V) → ExtractionOfGaussianFlagsPartII §4.15(c); NoPort(V) → ExtractionOfGaussianFlags §2.5(c); every file f → 1.8; Stack(V, W) → ExtractionOfGaussianFlags §2.4(b) through 2.16(b); 1 ≤ dim W and val dim W ledgerD-moderate → 2.16(b) with HyperfiniteLengthCategoriesPartIII §4.17(d); r > 0 not ledgerD-tiny → 1.8(b); Z legal, within [0, 1], reading only S → 2.17(a) with 2.11; signal → 2.14(d); growth → 2.13(b); gate → 2.12(c); renaming → 2.12(b); rectangles → 2.15(c) with HyperfiniteLengthCategoriesPartVI §4.13(d).

Downstream use: the charge theorem 1.8(b), 8 clauses: ledgerD ≤ G, Gossip(V), NoPort(V) → as above; the clock of the port's size → ExtractionOfGaussianFlags §2.5(c); the room → 1.1(c); the net of the mixed generator → 1.8 with SamplingFromExpandingNets §1.6(a); X within [0, 1] with res(ℓ)·edge ≤ 100·variance → 1.7; variance(X) = res(cols)·r and r not tiny → 1.8(b); the three energy bounds → 1.8(a) with 1.3(e), 1.4(a), 1.4(d).

Downstream use: the power law 1.7, 7 clauses: clock and Port(c, V) false → SamplingFromExpandingNets §§1.1, 1.6(c); Room(c, I, Seeds_n(J)) → 1.1(c); 1 ≤ n ≤ iterCap, n G-moderate → 1.7 with ExtractionOfGaussianFlagsPartII §1.2(d); Gossip(V) → ExtractionOfGaussianFlagsPartII §4.15(c) through 1.5(b); the witness F → 1.2 for the right-walk net of 1.5(c); the smoothing and its three estimates → 1.6; variance not negligible and the inequality → 1.7.

The Summary opens with the end goals and the chain to them (the zeros of the completed L-function of an elliptic curve over ℚ, rank equal to order of vanishing, finiteness of Tate–Shafarevich groups, through the extraction theorem of ExtractionOfGaussianFlags, Parts IV and VI and VerticalFluxReduction), as the filed "Why it matters" gives them.

### Copyright, licences and scope

The README's statements were set beside the declarations (17 sections) and the docstrings of Air, Room, Trail, Charge, pad, Good, Print and Raw in the library, and its five passages about the manuscript beside §13.2.2–§13.2.4 and Theorem 13.5: the prose is the roadmap's own, no sentence follows a source's clause by clause, and no table, figure or list is taken over. The layers were set beside the manuscript's contents (three subsections, §13.2.2–§13.2.4, built on column additions, truncated walks, matchings and barycentres, none of which the 17 sections follow) and beside the library's module tree. The split into two layers falls where the library's two folders split, at the charge theorem; that split is the first headline, every section of Layer 2 except 2.16 needs 1.8 directly or through 2.9–2.11, and inside the layers the order differs from the import order (Room is imported by Air, and Kit imports Cycle, while 1.1 precedes 1.2 and 1.5), the sections being the filed ones, which the other parts of the family cite by number.

Source independence: 30 passages compared with 2 sources, none shared; largest share OAI26lib, 17 of 22 locator blocks; contents compared with OAI26TSF §13 and with the module tree of OAI26lib: independent, the two-layer split being forced by the dependencies on 1.8.

Research link: the charge and the raw cube are the first two steps of the collection's formal proof of the extraction theorem for Gaussian flags (OpenAI 2026, OAI26TSF Theorem 13.5 and §13.2), which that preprint uses for finiteness of Tate–Shafarevich groups; rests on the README's scope paragraph, OAI26TSF §13 and OAI26lib Kayak/Raw.lean.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried", meets the published-mathematics, personal-mathematics and importance tests for the unrefereed OpenAI formal development, whose declarations power_law, charge and raw (openai/math at 25d68c0, opened here) carry the three headlines. Field: mathematics (metric inequalities for flags, finite sampling). No cited author matches the submitter.

Filed text: 17 sections compared; departures: none. Filed §15(b)–(c) is carried as corrected by the first round's finding F02 (the run, time and stream hypotheses, which the source has); the clauses 1.3(f), 1.6(e), 1.7(a), 2.10(c) and 2.16(c) are additions beside the filed statements, which all stay; the filed statuses (T1, proved in the collection's Lean development) and citations are carried, the citations at the ids the cited texts have now.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and a design has no Lean file. The source library was read as text; nothing was built.
- ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII are designs under review on the board, not yet on main, in an open roadmap pull request or in the merge order. Their texts were read at the heads named above and state what is cited; whether those designs are accepted, and their place before this roadmap in the merge order, are settled when they are.
- Ownership against the open roadmap pull requests was checked with the search over their heads; the board packages other than the six named above were not searched.

Automatic checks set aside as false positives: the seven citations reported as found nowhere (HyperfiniteLengthCategories and its Parts II, III, IV and VI, ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII) are citations of designs on the board, each opened and read as listed above.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5b0532e88b6a8044fbd3ab4c8c3ed810ea87babc", "job": "REV-DESIGN-ExtractionOfGaussianFlagsPartIII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
