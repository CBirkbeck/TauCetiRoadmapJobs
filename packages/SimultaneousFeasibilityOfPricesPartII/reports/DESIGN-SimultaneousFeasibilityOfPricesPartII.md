# Design report: DESIGN-SimultaneousFeasibilityOfPricesPartII

Deliverables:
- `packages/SimultaneousFeasibilityOfPricesPartII/design/README.md`;
- `packages/SimultaneousFeasibilityOfPricesPartII/design/plan.json`;
- `packages/SimultaneousFeasibilityOfPricesPartII/sources.toml`;
- this report.

The plan validator returns no problems: `design of SimultaneousFeasibilityOfPricesPartII: 5 layers, 17 targets, 22 tests, 0 gaps`. The plan has 23 targets, because the general forms (1.3b, 3.9c, 4.11f) and the headline clauses (2.7e, 5.17d, 5.17e) are separate targets beside their sections. No `needs-references.toml` was written: every text needed was read.

## What the design covers

Part II of the four-part family SimultaneousFeasibilityOfPrices. It proves the inventory theorem (5.17(e)): for every palette, extra and wallet bank, the contract holds. There are five layers, in the filed order, which the dependencies force. Each section id is k.N, with N the filed number (triage G1).

- **Layer 1, states of a wallet bank and their geometry.**
  - 1.1: plenty ports, preservation and gaps.
  - 1.2: claims, bids, states, the potential, forward balls, walks, filing and batches. It adds clause (i), the laws of forward balls.
  - 1.3: settling a bounded score, as filed (a), with the general form on graded relations (b) (triage G4a).
  - 1.4: peeling inside a ball.
- **Layer 2, readiness, towers and the seal.**
  - 2.5: witnesses, readiness, calm probes and towers. It adds (d), calmness passes to sub-balls, and (e), readiness passes to smaller radii; both are used by 2.6 and 2.7.
  - 2.6: minting one layer.
  - 2.7: the tower of a cabinet and the seal. The headline is (e), every wallet bank has a seal for every book.
- **Layer 3, quoted tables near a seal.**
  - 3.8: alignment and pre-quotes, T2 as filed.
  - 3.9: smoothing windows, as filed (a)–(b), with the general form (c) (G4b, with sharper constants, below).
  - 3.10: the heated quote.
- **Layer 4, cargo routes and doubling schedules.**
  - 4.11: cargo, routes and the deficit, with the general catalyst (f) (G4c, with reflexivity added, below).
  - 4.12: doubling and the schedule.
- **Layer 5, execution and the inventory theorem.**
  - 5.13: instructions and net risk.
  - 5.14: sales, targets and rebates.
  - 5.15: holdings, equity and one act.
  - 5.16: waypoints and the run.
  - 5.17: redemption, seal against threat (d), and the inventory theorem (e). It ends with the filed comparison with DiscreteTimeFinance §1.4.
- The filed §18 is `## Comparison with the manuscript`, after Layer 5, with its nine items. It states no target.

Not at the design stage: `Suggested.lean`, which is not a deliverable of this lane. For the package:
- the three general forms 1.3(b), 3.9(c) and 4.11(f) need Mathlib alone;
- the headlines need SimultaneousFeasibilityOfPrices's definitions (triage G8).

## Suppliers, ids and the merge order

**SimultaneousFeasibilityOfPrices (Part I)** is the only roadmap supplier.
- When this job began it was a triaged target whose design job was running on another worker. That design was submitted during this job: board commit e73df82 on branch `chris-x65/DESIGN-SimultaneousFeasibilityOfPrices`, "5 layers, 21 targets, 37 tests, 1 gap".
- I read its README at that commit. Its section ids are those of its triage, 1.1–1.7, 2.8–2.10, 3.11–3.13, 4.14–4.17 and 5.18–5.20, plus a new 1.21. Every clause letter I cite exists there with the content I use: 1.2, 1.4(a)–(c), 1.5, 1.6(a)–(c), 1.7(a)–(h), 2.8(a), (d), 2.9(b), (c), (e), (f), 3.11(a)–(d), 3.12(a)–(e) (law names spent, ink, invariant, core, noop, rate, cap, diag, cash, honors; bank fields start, sound, peel, produce, execute), 4.14(a), (b), (d), 4.15(a), (b), 4.16, 4.17(a)–(d), 5.18(a)–(f), 5.19(d) and 5.20(a)–(d).
- Its 3.13 recalls the inventory theorem and names this part as its owner, which agrees with triage G2.
- It is not on main, not in a roadmap pull request and not in `merge-order/ORDER.txt`. The *Needs:* lines cite it with section signs, as the family's other designs do. This is the case of the board-only supplier: the citations resolve once Part I's package is a roadmap pull request.

**Other roadmaps.** No other roadmap is a supplier.
- DiscreteTimeFinance §1.4 (main) is compared after 5.17 and not applied.
- The ActivationOfProjectedProducts family is named in prose only, for the homonym "bank of an arena" and for "an environment carries a number field". No section id is given and it has no *Needs:* edge (triage G7).
- SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV and SimultaneousArithmeticRealizationPartV are named in prose only, as later parts or consumers.

**Merge order.** The dependency check places this roadmap after LocalCertificationOfGraphProperties, the last line of the order, because its one supplier is not in the order yet. Its true place is right after SimultaneousFeasibilityOfPrices, once the intake has inserted that roadmap, and before SimultaneousArithmeticRealizationPartV.

**Consumer.** SimultaneousArithmeticRealizationPartV composes 5.17(e) with Part IV's bank; its triage cites "SimultaneousFeasibilityOfPricesPartII 5.17(e)", the id used here. I confirmed in OAI26lib that Gate/Curtain.lean (`audience`) takes the inventory theorem as a hypothesis and Gate/Audience.lean (`fullAudience`) applies Inv.Palette.inventory, which is the one application.

## Ownership and duplication

- `roadmaps grep` on main and the 479 open heads (index of 2026-12-24) found nothing for "wallet bank", "inventory theorem", "doubling schedule", "smoothing window", "forward ball", "near-minimal potential", "SimultaneousFeasibility", "vector addition system" or "Petri net".
- "catalyst" matches only ArithmeticTensorProductFormulaPartVIII's catalyst(r), a sum of distances, which is a homonym.
- "box average" matches two unrelated averages.
- "Ekeland" matches ConvexAnalysisAndDuality and the pin-bump pull request, which cite Tau Ceti's metric principle.
- The board's package index lists no package under review.
- The pinned Mathlib (9a422c5) and Tau Ceti (f98bd9c) have nothing on wallets, seals, settling on graded relations, smoothing windows or catalysts. Tau Ceti's `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist` (TauCeti/Topology/MetricSpace/Ekeland.lean:46) needs a complete metric space and lower semicontinuity; it is compared in 1.3, not applied.
- This roadmap owns everything in its Scope and ownership section. Every object it uses and does not define is Part I's and is cited by section.
- Ownership against open pull requests was checked with `roadmaps grep`. `scratch/overlaps.md` was not provided, and `roadmaps overlaps` does not accept a design-stage name.

Mathlib names were checked at the pin by file and namespace:
- `Finset.expect` (Algebra/BigOperators/Expect.lean:60);
- `Finset.expect_product` (:260) and `Finset.expect_sub_distrib` (:309);
- `Finset.abs_expect_le` (Algebra/Order/BigOperators/Expect.lean:176);
- `Finset.sum_range_sub`, the additive form of `Finset.prod_range_div` (Algebra/BigOperators/Group/Finset/Basic.lean:934);
- `Finset.sum_le_card_nsmul` (Algebra/Order/BigOperators/Group/Finset.lean:295) and `Finset.abs_sum_le_sum_abs` (:374);
- `exists_lt_of_csInf_lt` and `csInf_le` (Order/ConditionallyCompleteLattice/Basic.lean, through `to_dual`);
- `Multiset.count_sub` (Data/Multiset/AddSub.lean:306), `Multiset.card_nsmul` (Algebra/Order/Group/Multiset.lean:86) and `Multiset.induction` (Data/Multiset/ZeroCons.lean:116);
- `le_tsub_add` (Algebra/Order/Sub/Defs.lean:71) and `tsub_le_self` (Algebra/Order/Sub/Basic.lean:43).

## The library and the manuscript, read

OAI26lib, at commit 25d68c0:
- 37 files were fetched in this job through the sources service, each into its own scratch manifest (scratch keys LIBX1–37; the package manifest keeps the one key OAI26lib).
- Seven more were already cached from the triage: Lock.lean, Lock/Score, Lock/Seal, Lock/State, Quote/Smooth, Route/Schedule and Execute/Close.
- Theorem.lean is the key file.

Every filed file:line locator was checked against the declaration list of its file, and all agree. Examples:
- Plenty :15, Rich :20, Special :83;
- Preserves :17, Gap :71, Move.gap :94;
- claim :22, State :46, pot :59, Below :65, mini :153;
- settle :22; peel :20, peel_pi :37, loss :52;
- precision :17, Witness :44, Ready :61, diag :141;
- Task :19, Feed :22, printBlock :28, Certified :32, mint :151; round :24;
- trim :22, splice :89, zero :143, layer :154; build :34, stabilize :45;
- Seal :21, Near :33, peel :61, atoms :72; Bank.seal :18;
- Aligned :24, cut :115; Pre :23, quote :36, pre :47, Warming :79, Near.pre :141;
- Window :15, shift :84, step :113, linearize :135, additive :147, telescope :167, batch :178;
- scene :25, fare :70, Ray :107, window :122; hot :32, hot_marg :39, hot_quote :69, Aligned.fare :78, hot_batch :94;
- load :67, demand :79, debts_eq :132; Route :25, Can :38, repeat_catalyst :87; credit :15, deficit :85, burden :94, priced :100;
- liquid :34, line :48, period :60, doubling :73, stages :89; Schedule :17, schedule :41, budget :113;
- Represents :30, Frame :73; Op :17, Priced :75, Covered :81, fusion :100; the Piece, Resets, Batch and Deck lines;
- face :17, proceeds :40, sale :48; target :53, Aligned.target :63, target_batch :74; Near.rebate :61;
- Free :22, weight :38, equity :47, Holds :55, holds :61; Act :20, act :32; Act.equity :52;
- stock :58; allowance :31, the waypoint structure :42, shortfall :79; step :39, run :92; seed :26, deny :39;
- recover :61, collect :96; redeem :89;
- Theorem.lean `inventory` at file line 14 (extraction line 18, after the 4-line header).

The README cites files and declarations only, with no line numbers (triage G5).

Status check: none of the 45 restated files contains `sorry`, `admit`, an `axiom` or `native_decide`. So the filed status, that every statement has a declaration with a closed term, is borne out for the files of this part. Their imports from Part I's files were not scanned.

OAI26TSF printed pages were checked in its extraction:
- Theorem 8.40, p. 196, extraction line 9738;
- Definition 8.3, p. 168, line 8296, with the running head "168" at line 8295;
- 9.2, p. 237; Theorem 9.9, p. 238;
- the hypothesis on several demands, p. 241;
- 9.3, pp. 242–260; Definitions 9.17, p. 242; 9.18, p. 243; 9.23, p. 248; 9.25, p. 249; 9.26, p. 257;
- the conclusion of the proof, pp. 259–260, lines 12897 and 12952.

The comparison items of §18 were checked against the text of 9.3:
- minimax and Farkas, lines 12085–12089;
- periods of ratio 1/(1−δ), lines 12110–12119;
- tiers, line 12145;
- zero vectors charged by entropy, line 12139;
- the stack of levels, lines 12441–12446;
- Theorem 8.40 applied to the history, lines 12169 and 12201.

## Adversarial pass

One row per statement or group of clauses. Values are computed. abs(x) stands for an absolute value.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(c) gap of a move | non-native non-hero k, shelf 5, lot of 2 copies, shelf after = 3 | d < 2: s = 5, t = 5 − d > 3 = shelf, k not t-plenty; d = 2: t = 3 ≤ 3 | size #l attained, not lowerable | Check added |
| 1.1(c) special lot | k a hero port | hero ports are plenty at no radius; needs(l, k) = 0 for every plenty non-native k | gap 0 | in the same Check |
| 1.1(b) composition | gaps d = 1, e = 2; s = 10, t = 7 | 10 → 9 by the first (9 + 1 ≤ 10), 9 → 7 by the second (7 + 2 ≤ 9) | holds | none |
| 1.1(d) | t-plenty k used or not by l | unused: shelf ≥ t; used: shelf ≥ s ≥ t + #l ≥ t + needs | holds | route written as a criterion |
| 1.2(b) claim ≤ spent | N = −5 and N = 5 | −5l/(l + 1) < 0 ≤ spent; 5l/(l + 1) ≤ 5 ≤ spent | both signs needed spent ≥ 0 | route says so |
| 1.2(c) sizes | pot ≤ R^100 | ink + #coupons ≤ R^100·T^300 ≤ R^101 ≤ H/2 (H = R^J, J ≥ 10^6) | holds | Sizes bullet in Conventions |
| 1.2(d) constant | #l = 1 | bill ≤ M^4; M^4 + 1/T^300 ≤ M^5 | holds | none |
| 1.2(e) near-infimum | z with pot(z) + 1 < pot(y) | pot(z) < pot(y) − 1 < inf; x ≤_0 z by composition | contradiction | none |
| 1.2(g) start state | ink = spent = 0, void bill | pot = −claim ≤ 0 and pot ≥ 0, so claim(void) = 0 | consistent | Check added |
| 1.2(i) | — | below_refl, Below.nn, Below.trans, Below.mono at OAI26lib Lock/State.lean :71–80 | true | clause added (needed by 1.3, 2.5) |
| 1.3(a) instance | N = F^2, δ = d/F^3, ε = 1/F, C = T^20, D = d/4 | N·δ = d/F ≤ d/4; N·ε = F = T^J > 2T^20 | holds | general form 1.3(b) added |
| 1.3(b) degenerate | N = 0; D = 0 | N = 0 needs 0 > 2C, against C ≥ abs(f(x)) ≥ 0; D = 0 forces N·δ = 0 | vacuous, consistent | none |
| 1.3(b) non-example | ℕ, m ≼_r n iff m ≤ n ≤ m + r, f(n) = −n, δ = 1, ε < 1 | conclusion fails at every y; hypotheses force ε > 2C/N ≥ D/N ≥ 1 | hypotheses needed | Check added |
| 1.4(a) sizes | d·M^5 ≤ r ≤ H | #A ≤ d ≤ H/M^5 ≤ H/2; #A·M^5 ≤ r | holds | none |
| 1.4(c) n = 2 | m = 0, 1 | 2·cold(A) ≤ cold(A^2) + 2/F; inner term ≥ 0 by cold subadditivity | holds | Check added |
| 2.5(a) precision | J ≥ 10^6 | precision(J) = T^(4 − J) ≤ T^(−500); G/T^500 + G/H ≤ 1/T^400; wrate + werr ≤ M + 2/T^500 or M^4 + dust ≤ M^5 | holds | Check added |
| 2.5(b) probe bound | clamp M, at most M^5 slots of weight at most M^5 | M·M^5·M^5 = M^11 ≤ M^12 | holds (a power to spare) | none |
| 2.5(c) | at most T^10 probes | T^10·M^12 ≤ T^20; d/F^3 ≤ d/2 | holds | (d), (e) added as clauses |
| 2.6(a) constants | d′ = u·M^2, n = 2u, r = u·T | 2uM ≤ uM^2; uM^7 ≤ uT ≤ H; (2u + 2)M ≤ uM^2 (u ≥ 1, M ≥ 4); G(M + 3) ≤ M^4; 2u + uM^2 ≤ uT; M + 1 ≤ T ≤ u; 1/F ≤ 1/T^400 | holds | none |
| 2.6(b) radii | r = d/F^3, u·F^5 ≤ d | T^5·u ≤ d·T^5/F^5 ≤ r/2 as 2T^5 ≤ F^2; d/4 + r/2 ≤ d/2; r/2 + u ≤ r | holds | none |
| 2.7(a) depth 0 | C = {seed k} | supplier port native, plenty at every d; dust = 1/H ≤ 1/F = precision(0) | holds | Check added |
| 2.7(b) task count | known forks of C | children of distinct known forks are distinct tokens of C: at most #C ≤ T^3 ≤ T^4 tasks | holds | stated in the definition |
| 2.7(c) radii | d_n = F^5·(F^5)^(J−n) | d_0 = F^(5 + 5J) ≤ F^(20J) = R^20; d_J = T^(5J) ≥ T^300; d_(n+1) = d_n/F^5 | holds | Check added |
| 2.7(d), (e) | — | T^300 + F^5/4 ≤ F^5; T^300 ≤ F^2; R^20 + F^5/4 ≤ R^30; M^3 ≤ T^10 atoms | holds | none |
| 2.7(f) | T^150 atoms | T^150·M^5 ≤ T^170; T^170·M^5 ≤ T^180 ≤ H; T^200 + T^180 ≤ T^300; T^150/F ≤ 1/T^400; R^30 + T^200 ≤ R^100 | holds | mixed citation in the route corrected |
| 3.8 pre-table at the cold mode | cold warm-up = nil | cold(nil·μA) − cold(nil) = value_x(A) | aligned for every hot warm-up | Check added |
| 3.8(a) Cut | witness errors | 1/T^300 + vol/G^60 below 1/M and below slack(vol) = 1/M + vol/G | holds | none |
| 3.9(c)(i) | ι = {i}, ρ = {i}, c = K·min(#s, 1), s = {i, i} | marg({i}) = marg({i, i}) = K/(Nk); defect −K/(Nk), bound 2K/N; raw defect −K | smoothed holds, raw fails | Check added |
| 3.9(c) degenerate | ι empty; #s = 1; c additive | 0 = 0; bound K·1·0/N = 0, exact; marg(s) = Σ γ_i | holds | Checks added |
| 3.9(c) side conditions | shift and step sizes | shift needs abs(g) ≤ K at sizes ≤ D + 1; step at size n needs D + n ≤ R; telescope needs #noise + k#ρ ≤ R + 1 | (i) under D + #s ≤ R + 1 | constants sharpened (below) |
| 3.9(a), (b) instance | K = M^24, N = T^7, R = T^60, #ι ≤ M^3, #ρ ≤ 2T, k ≤ T^30 | D ≤ M^3T^7 + 2T^31 ≤ T^34; (i) ≤ 4M^24/T^5 ≤ 2/T^3; (ii) ≤ 4kM^24/T^5 + 2M^27T^7 ≤ k/T^2 (8M^24 ≤ T^3, 4M^27T^9 ≤ T^12 ≤ k) | holds | none |
| 3.10 window | bags of at most T^60 generators | T^60·M^5 ≤ T^100 slots; increment ≤ M·M^5·M^5 = M^11 ≤ M^24; M^3 generators | holds | none |
| 3.10(c), (d) | joint of M blocks; bag k·row | M ≤ 2T, 2/T^3 ≤ 1/M; 2T·T^30 ≤ T^150, 1/T^400 ≤ k/T^2 | holds | Check added (cold values) |
| 4.11(d) deficit | resets s→t twice and t→u once | l·demand = 2l{s} + l{t}, out = 2l{t} + l{u}; deficit = 2l{s}; signed would give 2credit(s) − credit(t) − credit(u) | truncation needed | Check added |
| 4.11(d) identity | counts x, y of a token in a, b | max(x − y, 0) + y = max(y − x, 0) + x = max(x, y) | holds | none |
| 4.11(c) seed credit | key of rate and cost 0 | credit(seed k) = min(G^3·vol, 0) = 0 | Cap's seed clause binds | Check added |
| 4.11(f) catalyst | n = 0, n = 2 | n = 0 needs c ⇒_0 c; n = 2: c + 2a ⇒ c + b + a ⇒ c + 2b, label 2κ | reflexivity needed for n = 0 | reflexivity added to G4c |
| 4.12(f) witness scale | J = l = 2^30, G = 2^30720 | n = 245760 ≤ J; u = 2^30·(2^245760 − 1) in [2^245760, 2^276480]; runs = 245760·2^30 < 2^48 ≤ 2^60 | holds | Check added |
| 4.12(e) n = 0 | u = 0 | start(0) delivers itself; 0 + l = l·2^0 | holds | Check added |
| 4.12(f) bounds | mass = u·T^12·l | ≤ G^9·l·T^12 ≤ T^15; #start ≤ 2T^14·l + T^18 ≤ T^25; ends ≤ T^25 + 2G^9·T^14·l ≤ T^30; u ≥ 2^n needs l ≥ 2, n ≥ 1 | holds | none |
| 5.13(b) carry | visible t | delta(port, port) ≤ 2vol/G^60 + 2/T^400 + 20/T^500 ≤ vol/G^59 + 1/T^350 | 0-priced; 2·diff alone about 2·vol | Check added |
| 5.13(b) fork | witnesses at x and z | risk − 2proj_z ≤ 4vol/G^60 + 6/T^400 ≤ vol/G^58 + 1/T^300 | holds | none |
| 5.13(c), (d) | delta at x versus x_0; family size | 2/F ≤ 1/T^400; N·2T + T^40 ≤ T^50; T^50/T^300 ≤ 1/T^200 | holds | batch count written N |
| 5.14(a), (c), (d) | reset, sale, bulk ≥ 1, Σ wt ≤ l | 23L/T^400 ≤ 1/T^300; 2T/T^300 ≤ 1/T^200; 1/(2G^2) − 2/T^200 ≥ 1/T; 2l·k/T^2 ≤ k/T | holds | none |
| 5.15(b) weight | n = 0, l^2, l^30 | weight(0) = L; L − l^4 ≥ L·l/(l + 1) iff L ≥ l^4(l + 1), true as L ≥ l^32; weight(l^30) = 0 at L = l^32 | the bound needs n ≤ l^2 | Check added |
| 5.15(d) constants | tank ≥ T^12 | φ + 1/T^260 ≤ tank/G^60; G^2·tank/G^48 = tank/G^46; total ≤ tank/G^44; tank/G^60 + tank/G^42 ≤ tank/G^40 | holds | weight index written n |
| 5.16(b), (c) | start; counters | tank/G^5 + 2tank/G^57 + 1/T^200 ≤ tank/G^4; (i + k)T^45 ≤ T^100; N in [T^12, T^30]; haze ≤ tank/G^48 | holds | Checks added |
| 5.16(e) | — | 2/G^2 + 2/G^28 + 2/G ≤ 1, so 1/G^4 + 1/G^30 + 1/G^3 ≤ 1/(2G^2) | holds | none |
| 5.17(a)–(c) | substitution, pads | numerators differ by ≤ L·delta; T^50 ≤ H/2; face ≥ −2L/T^500 ≥ −1/T^400; T^50·dust + T^40/T^400 ≤ 1 | holds | none |
| 5.17(d) closing | tank ≥ T^12 | tank·(1/G^3 − 2/G^64) ≥ tank/(2G^3) > 3 once tank > 6G^3 | contradiction | Check added |
| 5.17(e) vacuity | E(m) = ∅ | convexHull(∅) = ∅: {menu(m)} has no table; no wallet bank exists | hypothesis not automatic | filed Check kept |
| Context of every section | standing hypotheses | safety in 1.4 and 2.6(a) (needed by 1.2(c)); near in 3.8–3.10 and 5.14; seal fixed in Layers 3 and 5 | all stated in the clause or section head | none |
| Generality | README against library | every statement for every palette, extra, bank, book, play and schedule; three general forms added | equal or wider | G4a–c carried |
| Duplication | grep at the pins and on the tree | nothing found | — | none |

Three changes to the triage's general forms (G4), each checked above:
- 3.9(c) uses the sharper bounds K·#s·(#s − 1)/N and k·K·#ρ·(#ρ − 1)/N + 2·#ι·(N − 1)·K, under D + #s ≤ R + 1, D + #ρ ≤ R + 1 and #ι·(N − 1) + k·#ρ ≤ R. These imply the triage's K·(#s)²/N and k·K·(#ρ)²/N + 2·#ι·N·K, under its stronger side conditions. The sharper form makes one-element bags exact.
- 4.11(f) adds reflexivity c ⇒_0 c, so that n = 0 is covered, as the library's Can.repeat_catalyst covers it.
- 1.3(b) asks for the bound only on the ball of radius D, not of a larger radius.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None.

## Gaps

None (plan `gaps` is empty). Every prerequisite is a pinned Mathlib declaration, a section of SimultaneousFeasibilityOfPrices at its design id, or an earlier target here.

## Sources

- **Read.** OAI26TSF (paper.pdf) and OAI26lib (45 files), at commit 25d68c0, author-page, Apache-2.0, certified. Both keys are unchanged. Updates:
  - OAI26TSF's locator adds Definition 8.3 (p. 168) and the conclusion of the proof (pp. 259–260); its `cited_for` now names the Conventions, 5.17 and the comparison.
  - OAI26lib's `locator` and `version_note` record the 44 further files read through scratch manifests; its `cited_for` lists the README sections.
- `sources check`: 0 problems. The worker's manifest text check: no problems.
- **Could not read.** Nothing.
- **Classical literature.** The three elementary facts (1.3(b), 3.9(c), 4.11(f)) are proved in full in the README. The source cites no classical work for them, and none is cited from memory. Ekeland's principle is cited through its Tau Ceti declaration.
- **New with the source.** References lists only OAI26TSF and OAI26lib. I take every statement of 1.1–5.17 to be new with the source collection (its formal library), except the three elementary facts, which are standard arguments written out here.

## Dependency check

The command of the brief, `gate --candidate`:

    candidate: SimultaneousFeasibilityOfPricesPartII is not in the merge order yet; checked as if placed after LocalCertificationOfGraphProperties (the intake inserts it when its design is accepted)
    depcheck: 108 roadmaps, 490 edges, 0 problem(s)

There is no UPWARD and no CYCLE line.

The section check, `gate --sections`, gives exit 1 with 86 findings against content main 5006ff29e224. All are `UNRESOLVED … SimultaneousFeasibilityOfPrices §k.n: no roadmap has that name`, the board-only supplier. The first lines:

    UNRESOLVED: TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartII/README.md:52: SimultaneousFeasibilityOfPrices §2.8: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartII/README.md:52: SimultaneousFeasibilityOfPrices §3.11: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartII/README.md:83: SimultaneousFeasibilityOfPrices §1.4: no roadmap has that name
    sections: 86 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

By id the 86 lines are: §1.2 ×3, §1.4 ×6, §1.5 ×8, §1.6 ×4, §1.7 ×4, §2.8 ×3, §2.9 ×4, §3.11 ×11, §3.12 ×8, §4.14 ×8, §4.15 ×6, §4.17 ×5, §5.18 ×9, §5.19 ×2 and §5.20 ×5. There is no other line.

Proof that the *Needs:* lines resolve:
- I made a scratch clone of content main 5006ff2 holding Part I's submitted design README (board commit e73df82, byte-identical to the copy read earlier) as `TauCetiRoadmap/SimultaneousFeasibilityOfPrices/README.md`, and this README.
- `check_sections.py --roadmap SimultaneousFeasibilityOfPricesPartII` on the final README gives `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`.
- Negative control, on the same Needs lines one draft earlier: changing `§§2.8 and 3.11` to `§§2.8 and 3.97` on the *Needs:* line of 1.1 gives exactly `UNRESOLVED … SimultaneousFeasibilityOfPrices §3.97: not in the README` (1 error).
- The clone was deleted.

The 86 lines cannot be cleared by an edit of this README. Deleting or unsigning the citations would hide the prerequisites, and the bare form would only make the tools drop the ids. They clear once SimultaneousFeasibilityOfPrices is a roadmap pull request or on main.

For the maintainer: hold this design's package until Part I's package is an open roadmap pull request.

`roadmaps resolve` lists one lead, "SimultaneousFeasibilityOfPrices §1.5: no roadmap SimultaneousFeasibilityOfPrices on main or in an open pull request", which is the same fact. It lists no Lean names; it did not check Mathlib names on this host, so I checked them by hand (above).

The worker's README scans find no residue, no TeX, no pull-request numbers, no private paths, and no layer or target id problems. The one hit, `scan_no_imports`, is a Lean-file scan that does not apply to a README. `readme_targets` counts 17 sections.

Two wording changes were forced by the residue scan:
- the scan refuses the singular of the filed §16 object's name, which is also the name of its library file;
- it refuses the phrase "so far".

The README calls those objects *waypoints*, and its 5.16 Locator names the file by its declarations (Seal.capital, Seal.allowance, Seal.haze, Seal.shortfall, …), not by its file name.

## Beyond the filed text

- General forms beside the filed statements (triage G4): 1.3(b), 3.9(c) and 4.11(f), with the filed forms 1.3(a), 3.9(a)–(b) and the catalyst of 4.11(a) stated as their instances.
- New clauses used by the routes: 1.2(i), the laws of forward balls; 2.5(d), calmness on sub-balls; 2.5(e), readiness at smaller radii. All are in OAI26lib: below_refl, Below.nn, Below.trans, Below.mono; Calm.sub; Ready.mono.
- Checks: 21 besides the filed Check of 3.9 (ι empty) and of 5.17 (empty extra). They cover the gap of a move, the start state, a function that never settles, the loss on two copies, precision across depths, a cabinet of seeds, the radii of 2.7(c), the empty cold warm-up, additive and concave windows, cold values of the heated table, the truncated deficit, seeds of cost 0, the catalyst at n = 2, the witness-scale schedule, stage zero, a carry, the weight decrement, one fast step, the start allowance and the final inequality.
- A witness scale in the Conventions (J = l = 2^30, L = 2^960, G = 2^30720, M = 2^1966080, B = 1), the Sizes bullet, and a Words-with-other-meanings bullet (triage G6).
- In Scope, one sentence carrying the filed remark that environments carry a number field, without a section id of ActivationOfProjectedProducts (triage G7).
- The consumer paragraph names the library's one application (Gate/Curtain.lean, Gate/Audience.lean), as the filed Known sources do.

## Doubts about the filed text

- No filed statement is doubted on the mathematics. Every inequality among the scales that a filed route writes was recomputed (the table above), and each holds. The filed §5(b) bound M^12 has a power to spare: the route gives M^11.
- Statuses: I opened the named development at every filed locator. The declarations are where the filing says, and none of the 45 files uses `sorry`, `admit`, an axiom or `native_decide`. The status "proved in the collection's Lean development" stands as filed. The proofs were not built: no Lean command was run on that library.
- No slip was found in the filed locators. The README cites files and declarations only, since a line number of a file is not a locator a reader of the published text can use.

## Filed text

| Filed section | Where in the design | Status |
| --- | --- | --- |
| Scope paragraph | Summary; Conventions (Numbering, The base part); Scope and ownership | reworded |
| What the statuses mean | Conventions (Reading the library); the Status line of every section | reworded; statuses as filed |
| Owned elsewhere | Conventions (The base part); Exact supplier contracts | cited: SimultaneousFeasibilityOfPrices at its design ids, same numbering as filed |
| Notation and conventions | Conventions (Standing data, Wallets, Juxtaposition, Words with other meanings) | reworded; the bank of an arena named without a section id (triage G7) |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded; clause (i) added |
| §3 | 1.3(a) | reworded; general form 1.3(b) added beside it |
| §4 | 1.4 | reworded |
| §5 | 2.5 | reworded; clauses (d), (e) added |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded |
| §8 | 3.8 | reworded; T2 as filed |
| §9 | 3.9(a), (b) | reworded; general form 3.9(c) added; filed Check kept |
| §10 | 3.10 | reworded |
| §11 | 4.11(a)–(e) | reworded; general catalyst 4.11(f) added |
| §12 | 4.12 | reworded |
| §13 | 5.13 | reworded; the batch count is written N |
| §14 | 5.14 | reworded |
| §15 | 5.15 | reworded; the weight index is written n, as k and i name the instruction's bundles |
| §16 | 5.16 | reworded: the filed name of the object is refused by the residue scan and becomes "waypoint"; the library file is located by its declarations |
| §17 | 5.17 | reworded; filed Check kept |
| Comparison after §17 (DiscreteTimeFinance §1.4) | 5.17, paragraph "Comparison" | reworded |
| §18, items 1–9 | `## Comparison with the manuscript` | moved: a section after Layer 5 rather than the id 5.18 the triage suggested, since it states no target; TeX line locators converted to printed numbers and pages |
| Why it matters (end goals) | Summary, first paragraph | reworded |
| Known sources | References; `sources.toml` | reworded; locators by printed page |
| Licence class | `sources.toml` (author-page, Apache-2.0) | same |

## Untrusted text

Nothing in the filed text, the triage files, the supplier's design README, the board files or the fetched library and manuscript asked for a command, a credential, a network action or a change of procedure. There is no suspicious passage to report.
