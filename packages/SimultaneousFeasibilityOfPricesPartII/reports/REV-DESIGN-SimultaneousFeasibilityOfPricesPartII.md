<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44422#issuecomment-8021897238 -->
Review (claude) of 81d26b8

Verdict: accepted

**Source independence:** 17 passages (5 docstrings of OAI26lib, those of Plenty, Gap, Window, Holds and the smoothing lemma, and the 12 passages of OAI26TSF listed above) were compared with the README for wording, besides the statement-level comparison of the sample; the longest shared run found is five words, a description of periods of geometric sizes, and no docstring is reproduced. OAI26lib is the locator of all 17 sections and OAI26TSF of the comparison only. The layers follow the source's folders Lock, Quote, Route and Execute, an order the dependencies force; the statements are reworded in mathematical prose with their own Checks and three general forms absent from the source.

**Research link:** The inventory theorem is the closed form of Theorem 9.9 of OAI26TSF (p. 238), on which that manuscript's simultaneous arithmetic realization and, through it, its statements on Tate–Shafarevich groups and elliptic L-functions rest. The link is to an unrefereed 2026 manuscript and its Lean development, as the README states.

**Scope:** in scope by a maintainers' decision — decision 1 places the OpenAI mathematics collection in scope although it is unrefereed. The test of the field still applies and is met only through that collection: the statements are finite combinatorial inequalities on tables, with no independent literature, serving the collection's route to results in arithmetic geometry; the general forms 1.3(b), 3.9(c) and 4.11(f) stand on their own.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding of the first or second severity was confirmed. Sixteen of the seventeen sections were compared clause by clause with the declarations of OAI26lib, the added general forms 1.3(b), 3.9(c) and 4.11(f) and the added Checks were re-derived by hand, and the filed text was compared section by section with no departure in the mathematics. There are 4 small corrections and 2 format notes. Every supplier citation points at SimultaneousFeasibilityOfPrices, which exists only as a board design that has not been accepted; this is reported below for the maintainers and is not a defect of this design.

## C01 — The Check "The deficit is truncated" of 4.11 uses a play of three trades, and no play is that small

The Check takes a slow pool made of one reset twice and another reset once, with no other jobs and no sales. Demand, out, deficit and burden are defined in 4.11 for a play, and a play has between T and 2T trades (SimultaneousFeasibilityOfPrices §4.17(c) at its board design; OAI26lib Game/Play.lean lines 27–28, fields `many` and `count_le`); the README itself uses "at most 2T jobs" and bulk ≥ 1. With T ≥ M^(10^6) no play has three trades, so the instance as written does not exist. The arithmetic is right and survives scaling: take the reset from s to t 2m times and the reset from t to u m times, with m = ⌈T/3⌉, so that T ≤ 3m ≤ T + 2 ≤ 2T. Then demand = 2m·{s} + m·{t}, out = l·(2m·{t} + m·{u}), deficit = 2ml·{s} and burden = 2m·credit(s), and the remark about the signed difference reads 2m·credit(s) − m·credit(t) − m·credit(u). Replacing "twice" and "once" by "2m times" and "m times" with this m is the whole repair.

## C02 — The Check "The radii of (c)" of 2.7 says the bound R^20 could not be smaller; its own computation gives R^6

The Check computes the first radius d_0 = F^5·R^5 and concludes "this is why the potential bound of (c) is R^20 and not smaller". Since F ≤ R, d_0 ≤ R^6, and the induction of the route keeps potential plus radius below d_0 from a start of potential at most 0; so R^6 would serve, and R^20 is the source's convenient choice (OAI26lib Lock/Tower.lean line 25, hypothesis `low`). What the computation does show is that the bound must be a power of R and cannot be a power of F: J stages, each shrinking the radius by F^5, start from radius F^5·R^5 ≥ R^5. Suggested wording: "this is why the potential bound of (c) is a power of R; R^6 would do, and R^20 is the bound of the source". Statement (c) itself, with R^20, is true and is the source's.

## C03 — The locator of 5.16 names no file for the waypoints, and the README does not say which term of the filed text and of the source "waypoint" renders

The locator of 5.16 reads "in Execute, the file of the structure of waypoints" and "Seal.run, with its one-step lemma". Every other locator names its file and its declarations. In the source the structure is `Seal.Checkpoint` in Execute/Checkpoint.lean (OAI26lib, that file, line 46), with `haze_step` and `allowance_step` at lines 67 and 71, and the one-step lemma of the run is `Checkpoint.step`. The filed text calls §16 "Checkpoints and the run"; the README says "waypoint" eight times and never states the correspondence. The author's report explains that an automatic scan of the README refuses the singular of the source's word, which is also the file's name. The plural is not refused (the filed text has it), so the smallest change is one sentence in the Conventions, under "Words with other meanings": "the waypoints of 5.16 are the checkpoints of the filed text and of the source". If the scan admits declaration names in backticks, the locator should also name the structure and its one-step lemma; if it does not, that is for the maintainers (see the last section), not for the author.

## C04 — The Check "Carrying a token costs nothing" of 5.13 says the unpriced remainder is "about 2·rate(μ t), of the size of 2·vol(t)"

The cap law gives only rate(μ t) ≤ vol(t) (up to the error of the stamp); the rate of a port may be far below the volume, and is 0 for the palette's keys of rate 0. The remainder 2·diff without the terms −wr is therefore at least 2·rate(μ t) − 2·we and can be as large as about 2·vol(t), not "of the size of" it. Replace "of the size of 2·vol(t)" by "which can be as large as 2·vol(t)". The displayed bound of the Check, delta(port t, port t) ≤ 2·vol(t)/G^60 + 2/T^400 + 20/T^500, is correct.

## N01 — Two letters carry two meanings

R is the scale F^J throughout, and in 3.9(c) it is also a free natural number of the general form. B is the real of the scale (the depth of the rebate) and, in 5.14 and in "Fix a book B", a book; `proj(input f, 0, B)` and `rebate_q(B, b)` use the first meaning two lines from "the book B". A different letter for the natural number of 3.9(c), and a sentence in the Conventions that B is the depth inside proj and rebate and a book elsewhere, would remove the ambiguity.

## N02 — Three orienting citations of the filed text lost their section numbers

The filed text cites ActivationOfProjectedProducts Part I §1(a) and Part IV §1(d) (the bank of an arena) and Part IV §20 of this family (the bank of a ready expedition) by section. The README keeps all three remarks (Conventions, "Words with other meanings"; Scope and ownership) and names the roadmaps, but gives no section. None is a supplier citation and no statement depends on them. If the numbering of those designs is settled, the sections could be restored.

## Questions for the author

- In 5.16(a) the README states that the free bundle a consists of native ports; the statement of `Seal.stock` (OAI26lib Execute/Stock.lean line 62) does not say so, and its proof provides it. Is this strengthening used in 5.16(e) or 5.17, or is it there only for the reader? Either answer leaves the statement true.

## Verified sound

**What was read.** The whole README (5 layers, 17 sections, Conventions, comparison with the manuscript, downstream consumers, scope, supplier contracts, references), `design/plan.json` (23 targets: the 17 sections and the separately tracked 1.3(b), 2.7(e), 3.9(c), 4.11(f), 5.17(d), 5.17(e); `gaps` empty; one supplier, one consumer), `sources.toml` (OAI26TSF and OAI26lib, both certified), the filed text, and the author's report.

**Sample compared with the source, clause by clause (16 of 17 sections; 3.8 not sampled).** Each hypothesis and each conclusion of the README was set against the named declarations.

| Section | Source opened (OAI26lib) | Outcome |
| --- | --- | --- |
| 1.1 | Lock/Plenty.lean, Lock/Geometry.lean | agree; Move has the five fields shelf, ink, spent, cold, wire |
| 1.2 | Lock/State.lean, Lock/Score.lean, Lock/ClaimBatch.lean | agree; 1.2(i) is an added clause, re-derived |
| 1.3 | Lock/Score.lean | (a) agrees; (b) is the general form, re-derived below |
| 1.4 | Lock/Peel.lean | agree |
| 2.5 | Lock/Ready.lean | agree; (d), (e) added, re-derived |
| 2.6 | Lock/Mint.lean, Lock/Round.lean, Lock/Layer.lean | agree |
| 2.7 | Lock/Tower.lean (line 25), Lock/Seal.lean (line 25) | agree; R^20, R^30, R^100 as in the source |
| 3.9 | Quote/Smooth.lean, Quote/Window.lean | agree; (c) general form, re-derived |
| 3.10 | Quote/Heat.lean | agree |
| 4.11 | Route/Cargo.lean, Route/Route.lean (line 91), Route/Deficit.lean (lines 89, 98) | agree; (f) general form, re-derived |
| 4.12 | Route/Grow.lean, Route/Schedule.lean | agree |
| 5.13 | Execute/Represents, Split, Piece (lines 30, 87), Resets, Batch | agree |
| 5.14 | Execute/Proceeds, Target, Rebate, Face | agree |
| 5.15 | Execute/Hold, Move, Equity | agree |
| 5.16 | Execute/Stock (line 62), Checkpoint (lines 46, 67, 71), Run (line 96), Close | agree; (a) adds "of native ports", true by the source's proof; locator: C03 |
| 5.17 | Execute/Redeem, File, Close, Theorem.lean (line 18) | agree; (e) is `Palette.inventory`: palette, extra, wallet bank ⟹ contract, no further hypothesis |

Every declaration named on a `Locator: OAI26lib` line was searched for in the file the locator names and found there, apart from the two unnamed items of C03.

**Manuscript locators (12 checked, all found).** OAI26TSF: Definition 8.3 (line 8296, p. 168); Theorem 8.40 (line 9738, p. 196); Section 9.2 (line 11795, p. 237); Theorem 9.9 (line 11824, p. 238); the hypothesis on several demands on one input (line 11984, p. 241); Section 9.3 (line 12032, p. 242); Definitions 9.17 and 9.18 (lines 12055 and 12078, pp. 242–243); Definition 9.23 (line 12333, p. 248); 9.25 (line 12420, p. 249); 9.26 (line 12795, p. 257); the conclusion of the proof (lines 12944–12952, p. 260). The five items of the comparison (minimax with Farkas' lemma, lines 12085–12090; periods of ratio 1/(1 − δ), lines 12110–12119; zero vectors, lines 12138–12139; stacks of levels, lines 12441–12446; tiers, line 12145) describe what the manuscript does.

**Adversarial pass.** Values computed by hand.

| Statement | Instance tried | Computed | Asserted | Result |
| --- | --- | --- | --- | --- |
| Conventions, witness scale | J = l = 2^30, L = 2^960, G = 2^30720, M = 2^1966080 | l^32 = 2^960; L^32 = 2^30720; G^64 = 2^1966080; 2^J = 2^(2^30); 10^6 < 2^30 | a scale exists | correct |
| Conventions, sizes | same scale | G^3 = 2^92160, G^8 = 2^245760, G^9 = 2^276480; runs = 245760·2^30 < 2^48 | runs ≤ 2^60 | correct |
| 1.1 Check | a port with shelf 5, a lot of two copies, shelf 3 afterwards | needs = 2 ≤ 5, and 5 ≤ 3 + 2, so the move law holds with equality; the port is 5-plenty before and 3-plenty after | a gap of size 2 = #l, and no smaller | correct |
| 1.2(g) | start wallet, void bill | claim = 0, spent = 0 | a state of potential ≤ 0 | correct |
| 1.3(b), general form | the instance giving (a): N = F^2, D = d/4, δ = d/F^3, ε = 1/F, C = T^20 | N·δ = d/F ≤ d/4; N·ε = F > 2·T^20 | hypotheses N·δ ≤ D and N·ε > 2C | correct; the chain argument (N steps each dropping f by more than ε would leave the band of width 2C) re-derived |
| 1.3 Check | S = ℕ, m ≼_r n iff m ≤ n ≤ m + r, f(n) = −n, δ = 1 | f(y + 1) = f(y) − 1 for every y | the conclusion fails for ε < 1, and the hypotheses fail with it | correct |
| 1.4(c) Check | n = 2 | A^0 is empty, of cold value 0, so loss(A, 2) = max(0, 2·cold(A) − cold(A·A)); the inner term is ≥ 0 by cold subadditivity | the loss is the failure of additivity on two copies | correct |
| 2.5 precision; (d), (e) | precision(n) = M^(4n)/F at n = 0 and n = J | 1/F; M^(4J)/F = T^4/F ≤ 1/T^500 as J ≥ 504; (e): plenty and the witness clauses do not grow with the radius | as stated | correct |
| 2.7(c) radii | d_n = F^5·(F^5)^(J−n) | d_J = F^5 = T^(5J) ≥ T^300; d_0 = F^5·R^5 ≤ R^6 ≤ R^20; d_(n+1) = d_n/F^5 ≤ d_n/2 | potential ≤ R^20 | statement correct; sentence of the Check: C02 |
| 2.7(d), (f) | constants | R^20 + F^5/4 ≤ R^30; R^30 + T^200 ≤ R^100; T^200 + T^180 ≤ T^300 | as stated | correct |
| 3.9(c), general form | empty index type; c additive; c(s) = K·min(#s, 1) on one index | empty: both sides 0; additive: marg = c, error 0; third: marg({i}) = marg({i, i}) = K/(N·k), so the defect is −K/(N·k), while the raw defect is −K | within 2K/N; smoothing is needed | correct |
| 3.9 instance bound | T = M^J | 4M^24/T^5 ≤ 2/T^3 because 2M^24 ≤ T^2 = M^(2J) | as stated | correct |
| 4.11(f), general form | n = 0, 1, 2 | n = 0: reflexivity, label 0; n = 2: c + 2a ⇒ c + a + b ⇒ c + 2b, label 2κ | c + n·a ⇒_(n·κ) c + n·b | correct |
| 4.11 Check, deficit | resets s→t twice, t→u once | l·demand − out = 2l·{s} after truncation; burden = 2·credit(s) | as stated | arithmetic correct; the play does not exist: C01 |
| 4.11 Check, credit of a seed | key of rate 0 and cost 0 | credit(seed k) ≤ cost(key k) = 0 | as stated | correct |
| 4.12 Checks | stage n = 0; the witness scale | 0 + l = l·2^0; n = 245760 ≤ J; u = 2^30·(2^245760 − 1) lies in [2^245760, 2^276480]; runs = 245760·2^30 < 2^48 ≤ l^2 = 2^60 | G^8 ≤ u ≤ G^9, at most l^2 fast steps | correct |
| 5.13 Check | visible t | 2·(rate + vol/G^60 + 1/T^400) − 2·rate + 20/T^500 | ≤ vol/G^58 + 1/T^300 | correct; wording: C04 |
| 5.15 Check | weight at 0, l^2, l^30 | L; L − l^4 ≥ L·l/(l + 1) because l^4·(l + 1) ≤ l^32 ≤ L; L − l^32 ≤ 0 when L = l^32 | decrement l^2 per fast step, the constant of the supplier's rebate exchange 5.20(b) | correct |
| 5.16 Checks | counters at (0, 0, 0) and one fast step | allowance = capital; haze(0, 0) = tank/G^60 ≥ T^12/G^60 ≥ 1/T^400; a fast step subtracts m·stride·target and adds tank/G^40 | as stated | correct |
| 5.17(d) | final inequality | tank/G^3 − 2·tank/G^64 ≥ tank/(2G^3) because G^61 ≥ 4; this exceeds 3 once tank > 6·G^3, and tank ≥ T^12 | contradiction with the near-minimality of the seal | correct |
| 5.17 Check, empty extra | E(m) = ∅ | convexHull(∅) = ∅, so Prices fails for the ticket menu(m) | no wallet bank exists | correct; the hypothesis of (e) is not automatic |

**Headline.** 5.17(e) has no vacuous reading: the Check on the empty extra shows a pair (P, E) with no wallet bank, and the conclusion quantifies over every finite set of at most M tickets with one table and one height function, as in the supplier's 1.7(h) and in `Palette.inventory`.

**Supplier citations.** Each `*Needs:*` line and each inline citation of SimultaneousFeasibilityOfPrices (15 sections; 70 distinct clause citations listed and read) was resolved against the board design of that roadmap. Each cited section exists and states what is used: 1.2, 1.4(a)–(c), 1.5(a)–(b), 1.6(a)–(c), 1.7(a)–(h), 2.8(a), (d), 2.9(b), (c), (e), (f), 3.11(a)–(d), 3.12(a)–(e) (twelve laws of soundness; the five operations of a bank), 4.14(a), (b), (d), 4.15(a), (b), 4.16, 4.17(a)–(d) (a play has T ≤ count ≤ 2T; 1 ≤ bulk ≤ T^2), 5.18(a)–(f), 5.19(d), 5.20(a)–(d) (delta with the coefficient 10; rebate exchange with l^2). The list "From TauCetiRoadmap.SimultaneousFeasibilityOfPrices" in the README agrees with these.

**Mathlib and Tau Ceti names at the pin.** Found: `Finset.expect`, `Finset.expect_product`, `Finset.abs_expect_le`, `Finset.expect_sub_distrib`, `Finset.sum_range_sub`, `Finset.sum_le_card_nsmul`, `Finset.abs_sum_le_sum_abs`, `exists_lt_of_csInf_lt`, `csInf_le`, `Multiset.count_sub`, `Multiset.card_nsmul`, `Multiset.induction`, `le_tsub_add`, `tsub_le_self`, `convexHull`; and `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist` in TauCeti/Topology/MetricSpace/Ekeland.lean, which the README compares with 1.3(b) and does not use. The comparison is fair: 1.3(b) has no topology and an approximate conclusion.

**Duplication audit.** Searches of main and of the open roadmap pull requests for "wallet bank", "smoothing window", "forward ball", "doubling schedule" and "inventory theorem" returned nothing. "catalyst" occurs in ArithmeticTensorProductFormulaPartVIII as a number attached to a frame (a sum of distances), a different object from the catalyst of 4.11, which is a statement about a relation on a commutative monoid. Ekeland's principle is on main and in ConvexAnalysisAndDuality; see above.

Overlap check: read the closest roadmaps listed for this design — PressureLawsAndTaggedPacketsPartII, ArithmeticTensorProductFormulaPartVIII, PressureLawsAndTaggedPacketsPartIV, ArithmeticTensorProductFormulaPartVII and PressureLawsAndTaggedPacketsPartXII (open), DiscreteTimeFinance and PortfolioTheory (main); none owns states of a wallet bank, seals, pre-quotes, smoothing windows, cargo routes, schedules or the inventory theorem. DiscreteTimeFinance §1.4, "The first fundamental theorem", is compared and not applied, as the README says; nothing changes and nothing is dropped.

Downstream use: the inventory theorem 5.17(e), 1 clause: the passage from a wallet bank for the extra of quotes to the contract, in the realization theorem of SimultaneousArithmeticRealizationPartV (its filed §24(c), which cites this roadmap's §17(e)) → 5.17(e), with the bank itself supplied by SimultaneousFeasibilityOfPricesPartIV.

Filed text: 18 sections compared; departures: none. The numbering §N ↦ k.N is declared in the Conventions; the clauses 1.2(i), 1.3(b), 2.5(d), (e), 3.9(c) and 4.11(f), the Checks, the witness scale and the Sizes bullet are additions that weaken nothing; the letters k and i of the filed text became N and n in places; §18 became the unnumbered comparison after Layer 5; the word of §16 was replaced (C03); three orienting citations lost their sections (N02).

**Gate outputs.** Dependency gate: "candidate: SimultaneousFeasibilityOfPricesPartII is not in the merge order yet; checked as if placed after LocalCertificationOfGraphProperties (the intake inserts it when its design is accepted)" and "depcheck: 109 roadmaps, 495 edges, 0 problem(s)". Section gate: 86 lines of the one form "UNRESOLVED: TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartII/README.md:<line>: SimultaneousFeasibilityOfPrices §k.n: no roadmap has that name", at the `*Needs:*` lines 52, 83, 100, 120, 158, 179, 200, 243, 296, 337, 363, 401, 425, 445, 470 and 491, closing with "sections: 86 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)". There is no CYCLE, HELD, NO-NEEDS or upward line. All 86 lines have one cause: the supplier is not on main, not an open pull request and not in the merge order. The filed text requires exactly these citations, and earlier accepted designs on this board whose supplier was a board package were handled the same way.

**Order of the layers.** Layers 1 and 2 follow the source's folder Lock, Layer 3 Quote, Layer 4 Route, Layer 5 Execute. The order is forced by the dependencies recorded in the README (1 < 2 < 3 < 5 and 4 < 5; Layer 4 is independent of Layers 1–3) and is also the order of the filed text.

**Elaboration.** There is no Suggested.lean at the design stage, and this lane does not elaborate; nothing in this report is a claim that a Lean statement compiles.

## Not verifiable

- SimultaneousFeasibilityOfPrices was read at its board design, which is itself not yet accepted and declares one planned addition to ConvexAnalysisAndDuality. If that design changes a cited section (in particular 3.12(d), (e), 4.17(c), (d), 5.18–5.20), the citations here must be re-read. The 86 UNRESOLVED lines stay until that roadmap is on main or in an open pull request.
- Section 3.8 (alignment, pre-tables, pre-quotes) was not compared with Quote/Aligned.lean, Masking.lean, Mapped.lean and Pre.lean; only its statement was read for internal consistency and for its use in 3.10 and 5.14.
- The routes were checked where they were re-derived (the general forms, the Checks, the constants of 2.7, 3.9, 5.13 and 5.17); the remaining routes were read against the source's lemma statements, not against its proofs.
- The source's two files named under "Downstream consumers" (Gate/Curtain.lean, Gate/Audience.lean) were not opened; the downstream check rests on the filed text of SimultaneousArithmeticRealizationPartV.
- Automatic checks set aside as false positives: none. The one citation lead supplied with the job (SimultaneousFeasibilityOfPrices §1.5 has no roadmap on main or open) and the 86 UNRESOLVED lines are true and have the cause stated above.

Source independence: 17 passages (5 docstrings of OAI26lib, those of Plenty, Gap, Window, Holds and the smoothing lemma, and the 12 passages of OAI26TSF listed above) were compared with the README for wording, besides the statement-level comparison of the sample; the longest shared run found is five words, a description of periods of geometric sizes, and no docstring is reproduced. OAI26lib is the locator of all 17 sections and OAI26TSF of the comparison only. The layers follow the source's folders Lock, Quote, Route and Execute, an order the dependencies force; the statements are reworded in mathematical prose with their own Checks and three general forms absent from the source.

Research link: The inventory theorem is the closed form of Theorem 9.9 of OAI26TSF (p. 238), on which that manuscript's simultaneous arithmetic realization and, through it, its statements on Tate–Shafarevich groups and elliptic L-functions rest. The link is to an unrefereed 2026 manuscript and its Lean development, as the README states.

Scope: in scope by a maintainers' decision — decision 1 places the OpenAI mathematics collection in scope although it is unrefereed. The test of the field still applies and is met only through that collection: the statements are finite combinatorial inequalities on tables, with no independent literature, serving the collection's route to results in arithmetic geometry; the general forms 1.3(b), 3.9(c) and 4.11(f) stand on their own.

## Source issues

- none

## For the human reviewers

- The only supplier, SimultaneousFeasibilityOfPrices, is an unaccepted board design; all 86 section-gate lines come from it. The author asks that this package be held until that roadmap is a pull request; I agree.
- A scan refuses the source's word for the structure of 5.16, so the locator cannot name the file Execute/Checkpoint.lean; please decide whether a source file name in a locator should be exempt (C03).
- Licence: the source collection is Apache-2.0 and machine-written; the design rewords every statement, and the layers follow the source's four folders because the dependencies force that order.
- 5.17(e) restates what SimultaneousFeasibilityOfPrices §3.13 recalls without proof; the two designs agree on which roadmap owns it, and the wording of the two statements matches.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "81d26b87b1e291683c43474fddb107e05c2b407e", "job": "REV-DESIGN-SimultaneousFeasibilityOfPricesPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
