<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44388#issuecomment-8020819549 -->
Review (claude) of 6339092

Verdict: needs_changes

**Source independence:** 10 passages compared with 2 sources (5.14 items 1, 2, 3, 6, 9, 11 and the locator of 4.15 with OAI26TSF; 1.1(d), 1.2(b), 3.6(a) and 3.7 with the docstrings of OAI26lib), none copied, one echo of five words (N02); largest share OAI26lib, 14 of 15 Locators lines; contents compared with OAI26lib (a set of files, of which each section groups two to six) and with OAI26TSF Section 8.4 (one section, organised by ordered declarations and arenas where the roadmap has one symbol space, charts and traces): independent.

**Research link:** the letter supply is the calculus of successive tests of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, Section 8.4 and Theorem 8.40, in the form of that collection's Lean library; the activation inequality read in it (Proposition 8.43 there) serves the collection's results on zeros and ranks of elliptic curves and on Ш. Rests on the README's Summary and on OAI26TSF, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib and OAI26TSF (openai/math, unrefereed, read at the commit the manifest names). Field: mathematics. No author of the sources matches the roadmap's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The sections of PressureLawsAndTaggedPacketsPartIV are cited without a sign on every `*Needs:*` line and in every Dependencies paragraph, so the supplier edges to its 1.1, 2.2 and 2.3 are not read

   The schedule of the work is built from these lines, and an id of another roadmap that carries no sign is not read as a section of that roadmap: the edge to the supplier's section is lost, and because this roadmap has sections 1.1 and 2.3 of its own, "PressureLawsAndTaggedPacketsPartIV 1.1" (on the `*Needs:*` lines of 2.3, 2.4, 3.8, 4.10 and 5.13) and "PressureLawsAndTaggedPacketsPartIV 2.3" (on the `*Needs:*` line of 2.3 itself) can be taken for this roadmap's own sections.

   How I know. The form occurs on the `*Needs:*` lines of 1.1, 1.2, 2.3, 2.4, 3.6, 3.8, 4.10, 5.12 and 5.13 (lines 71, 104, 147, 190, 269, 337, 409, 521, 552) and in the five Dependencies paragraphs (lines 121, 235, 349, 495, 589). Run on the README as written, the section check reads the cited sections of PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartII at the heads of the pull requests that add them, and does not open PressureLawsAndTaggedPacketsPartIV at all. On a copy in which each of these ids has its sign (`PressureLawsAndTaggedPacketsPartIV §1.1`, `§2.2`, `§2.3`), the same check reads all three roadmaps, PartIV at the head of the open pull request that adds it, and reports no cycle and no unresolved section. The reason the design gives for leaving the signs out, that PartIV was a package on the board only, no longer holds: an open pull request of the roadmap repository adds its folder, with headings `### 1.1`, `### 2.2` and `### 2.3`.

   The smallest change: on those lines write `PressureLawsAndTaggedPacketsPartIV §1.1`, `PressureLawsAndTaggedPacketsPartIV §2.2`, `PressureLawsAndTaggedPacketsPartIV §2.3`, and for the lists `PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2`, `PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3`. Nothing else changes; the plan already writes them with signs. I opened the three sections at that head and each states what is used (see the citations resolved under Verified sound).

2. **F02** (P2) In 4.10(d) the sentence "if exact(d, f) ≤ A and d > 0, then f is live at 0 after the step" is false without the hypothesis that τ is ready for (A, B)

   A reader who takes the sentence as it stands (as one must take its two neighbours, the secant bound and the appending of C, which hold for every τ, A, B) gets a false statement, and a consumer that cites 4.10(d) for publication would use it without checking readiness.

   How I know. Liveness at 0 is knowledge of exact(0, f) from the test 0 (3.8), and knowledge asks that exact(0, f) be based on every s ⊇ roots(τ) on which 0 is based, that is on every such s; so f must be supported on roots(τ). Take a declaration a that is not legal with #Pad_k ≥ 2, f = pad_a, A = exact(1, f), B = 0, and τ = start(∅). Then exact(1, f) ≤ A and 1 > 0, but pad_a is supported on no set of roots (the README's own Check of 1.2, "Finite use is not support"), so f is not live at 0 after the step. Under readiness the instance is excluded: A + B = exact(1, pad_a) is not based on roots(τ), hence no foot. The library's statement has the hypothesis (OAI26lib LX/Step.lean, Ready.publish, takes a proof of Ready and uses its basing), while its secant bound and appending lemma (Bid.peel, may_after) do not; the plan's entry for 4.10 lists "A + B a foot (ready)" among its hypotheses. The README sentence (line 398) opens a new "If" after the clause on readiness has closed.

   The smallest change: "if τ is ready for (A, B), exact(d, f) ≤ A and d > 0, then f is live at 0 after the step (it becomes public)". On the instance above the hypothesis fails, as it should. The filed text (§10(d), board issue 41530) has the same sentence in the same place; the correction is on the mathematics.

**Summary.** The design carries the filed text faithfully, its mathematics survived a computed adversarial pass on all fifteen sampled sections, and 438 library declaration names cited as locators were found in the files named. Two findings need a repair, both small: the citations of PressureLawsAndTaggedPacketsPartIV on the `*Needs:*` lines and in the Dependencies paragraphs carry no sign, so the section-level supplier edges to that roadmap are not read; and the publication clause of 4.10(d) is false as a self-standing sentence, because it lacks the readiness hypothesis its neighbours do not need. There are one small correction and three format notes, none blocking.

## C01 — The Downstream consumers paragraph says the activation inequality's counterpart is "Proposition 8.43 (p. 203) under Assumption 8.62 (p. 222)"; in the manuscript Proposition 8.43 is not conditional on that assumption

A reader who opens the manuscript finds the relation reversed. Proposition 8.43 (OAI26TSF line 10117, printed p. 203) states its lower bound for the activation with no reference to Assumption 8.62; Assumption 8.62 (line 11094, p. 222) is a lower bound for the standalone activation of a certificate on a block, and the manuscript later checks it by applying Proposition 8.43 at the prime two (line 13170). Both page numbers are right. Would "whose counterparts in OAI26TSF are Proposition 8.43 (p. 203) and Assumption 8.62 (p. 222)" say what is meant? The sentence is on line 594; no stated result of this roadmap depends on it.

## N01 — "the slope e of a desk" is attributed to PressureLawsAndTaggedPackets §1.7, which calls e(x) the ent of the identity of a desk and does not use the word slope

Conventions (line 37) and 1.2(a). PressureLawsAndTaggedPacketsPartIV §2.2 calls the same number the entropy e(x). One clause saying that "slope" is this roadmap's word for it would do.

## N02 — The locator sentence of 4.15 follows the wording of the manuscript's Theorem 8.40(3) closely

Line 480 shares with OAI26TSF line 9758 the runs "on disjoint products" and "the values of paired tests" (five consecutive words at most), in the same order. It is one short sentence; a rewording ("states that steps may be taken at once on independent parts and that values then add") would remove the echo.

## N03 — The proposed names in the plan sit under `ActivationOfProjectedProducts`, not under `TauCetiRoadmap.ActivationOfProjectedProducts`

The package stage will need the house namespace; the names themselves (for example `Env.Name.arg_inj`) coincide with the library's, on which see the last section.

## Questions for the author

- 4.9 cites OAI26lib LX/Enlarge.lean for the extension of traces and its criterion, and says the section is proved in the collection's Lean development. Neither you nor I could open that file (the service returns "unrecognised file" for it). The statements of 4.9(a) and (d) are corroborated by the files that use them (LX/Step.lean: extends_step, Ready.enlarge, Good.spectate_gain; LX/Entropy.lean: enlarge_p, spectate; LX/Deploy.lean: enlarge_p, enlarge_q), and the route is written out in the README. Is there another legal copy of the file from which the criterion of 4.9(a) (the map F with w_τ(Fκ) = w_σ(κ) and the inequality of prologs) can be read as the library states it?

## The adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(i) names of one level | Levels(n) against Ω; constant maps at levels 0 and 1 | levels(n) : Ω → Levels(n) is onto (fill the other declarations with any symbol; alphabets are nonempty), so equal arguments force equal names at one level; the constant map is the argument of a name at every level | true; needs "same level" (the Check has it) | none |
| 1.1(ii) | c = ∅; c = {a}, a of level L = i + 1 | ∅: f constant, level 0; {a}: Levels(n) contains the pad of a exactly when i < n, so n = L is the least level that works | true | none |
| 1.1(iii) intersections | x, y agreeing on u ∩ v; z = x on u, y elsewhere | z = x on u; z = y on v ∖ u and on v ∩ u (x = y there) | true | none |
| 1.2(i) | {a} alone; chart with no root | arg_a would use {a} ∩ {level ≤ n} = ∅, so be constant: not legal | true | none |
| 1.2(ii)–(iii) | illegal a with #Pad ≥ 2 and with #Pad = 1; a root with one symbol | pad_a uses c only if a ∈ c; with one symbol pad_a is constant and supported everywhere; a one-symbol root can be dropped from a sound chart without losing soundness | true | none |
| 1.2(b) capacity, units | library Key.Legal | bound is the station's slope e(pad_k), not the rate; after ·D/Z it is e_c(res_a) ≤ e(a), as the route of 2.5 uses | consistent | none |
| 2.3(a) | one desk of slope e, f = id, cold, T = X = Y = exact(d, id) | Q(cold, a, exact(d, id)) = max(d − a, 0)·e, convex in a | consistent | none |
| 2.3(c) | w = 0 | reads at depth 0 lie below reveals(0): 0 = 0·Q | true | none |
| 2.3(d) | one read at cold, starts a, b | max(d + e − a − b, 0)·ε ≤ max(d − a, 0)·ε + max(e − b, 0)·ε | true | none |
| 2.3(d) closure "(a + b)∗T from a∗T and b∗solid(T)" | a = 1, b = −1 | read (0·d, ℓ, f) from (d, ℓ, f) and exact(−d, f): the instance 3.7(b) uses | consistent | none |
| 2.4(e) | PartIV §1.1(d), third clause, x = D(d − u) | u shifted by −x is the read at the common start, ≤ reveals; bound D(d − u)·ent/Z = (d − u)·e_c(f) | true | none |
| 2.4(f) | one spot, T = 0, f = sym_p, r = e(p) | hypothesis (d − u)e(p) ≤ (d − u)e(p); conclusion (z − u)e(p), equal to (g) | consistent | none |
| 2.4(g), units | D = 2, Z = 4, slope log 2; u = 1, d = 0 | 2·log 2/4 = 0.346574; wrong unit gives 1.386294; without u ≤ d the formula gives −0.693147 against the true 0 | Checks true | none |
| 2.5(b) neutrality, a declaration added | T′ ≥ lead_c, starts −2w | q_d(T′) + w·e(a) = q_d(T′ + exact(−w, pad_a)) ≤ q_d(T′ + exact(−w, res_a)); then 2.4(f) with u = −2w < −w ≤ z gives (z + 2w)·e(a), the tax | true; w > 0 and −w ≤ z both used | none |
| 2.5 Check | {r}, T = 0, w = 1, e = log 2 | inc = w·e − w·e = 0; tax 2w·e would give −0.693147 | true | none |
| 3.6(a), Check | fast(2) on {κ(0) ≤ κ(1)} and its reverse; library fast | bind over atTop in the first coordinate, so κ(n − 1) is innermost; first set eventual, second not; z = κ(m + 1) is taken to ∞ before w = κ(m) | true; agrees with the manuscript's order (S first, then the step scales) | none |
| 3.6(ii)–(iii) | credits at v and at cold; r = 0 | credit(v) + credit(cold) = credit(v); at cold both sides scale because credit(cold) = 0 | true; (iii) would fail at a finite place | none |
| 3.7(b) | F with "F(y) < a ⇒ eventually F < a", eventually ≥ −1 − β | F < −1 − β somewhere would contradict properness, so inf F is finite, F ≥ inf F everywhere and F → inf F | true at every clock | none |
| 3.8(a), last clause | B ≤ T | B + T ≤ T and T + A ≤ B + A + T, so the discount at the test T gives the bid | true | none |
| 3.8(f) Lipschitz | PartIV §1.1(d), second clause | q(T + exact(b, f)) ≤ q(T + exact(a, f)) + (b − a)·e_c(f); exact(a, f) ≤ exact(b, f) absorbs the extra read | true | none |
| 4.9(b), Checks | start(s), test 0; start({r}), exact(0, sym_r) + exact(1, sym_r) | bill = −w·Σe → −∞; value q_R(v, 1, exact(0, sym_r)) + e(r) = 0 + e(r) > 0, so appending at fee 0 fails and at fee e(r) holds | Checks true | none |
| 4.10(b) | 0 ≤ a ≤ a + t | gap((a + t)∗A) ≥ (a + t)p − q(v, a∗A) − t·p = gap(a∗A); gap(0∗A) = 0 | true | none |
| 4.10(c)–(d) | step of start(s) on (roots(s, 1), 0) | charge Σe, saving 0, bill_step(0, cons(t, κ)) = t·Σe − t·Σe = 0 | true | none |
| 4.10(d) publication | A = exact(1, pad_a), a illegal with #Pad ≥ 2, B = 0, τ = start(∅) | exact(1, f) ≤ A, d = 1 > 0; f supported on no set of roots, so not live at 0 | false as a self-standing sentence | R02 |
| 4.11(a), (c), Check | start(s), rates log 2 and log 3 | H(sym_r) = e(r); tuple log 6 = 1.791759 = log 2 + log 3 | true, subadditivity sharp | none |
| 4.15(a) padding | sets {κ : P(rest κ)} | in fast(n + 1) iff {P} in fast(n), atTop on ℝ being proper; so the image of fast(n + 1) under rest is fast(n) and limits transfer both ways | true | none |
| 4.15(b), Check | τ = start({r}), σ = start({r′}), c = d = {r, r′}, w = 1, log 2, log 3 | inc_c = (2w·e + w·e′) − (w·e + w·e′) = w·e; left −1.098612, right 0 + (0.693147 − 1.098612) = −0.405465 | hypothesis on the roots of c and d needed and present; with it the identity holds at every clock, with no condition on w | none |
| 4.15(d), (f) | order(A + C, B + D); σ = pad^m(start(s)), step_σ(0, C) | = order(A, B) + order(C, D); charge p_σ(C@0) = 0, gap(s∗C@0) = 0, so step_σ(0, C) = pad^(m+1)(start(s)) | true | none |
| 5.12(a), Check | S₃ on one colour, π = (0 1), ρ = (1 2), ω(c, i) = i | act_(πρ)(ω)(c, 1) = ω(π(2)) = 2 = act_ρ(act_π ω)(c, 1); the other order gives ω(ρ(0)) = 0 | true; library act_mul agrees | none |
| 5.12(d) | x_i = y_j colours differ; I = ∅ | no π; π = 1 | hypotheses present | none |
| 5.13(a), (b) | starts s; one desk, f = id | Q_c(v, D·s, D∗T)/Z + Σ s_i·rate(d_i) from 4.9(b) with t(root_i) = s_i; H = Q_c(cold, 0, exact(D, f))/Z = ent_c(f)·D/Z; one desk: rate(d) | true, consistent with 2.4 and 4.11 | none |
| 5.14 | eleven items against OAI26TSF Section 8.4 | Definitions 8.30–8.39, Theorem 8.40(1)–(3), Realization and the ultrafilter sentence read at lines 9603–9772 and the proof at 9851–9911; each item describes what stands there | true | none |
| Summary headlines | each against its section | Neutrality = 2.5(b); Convergence = 3.7(b); Savings = 4.10(b), (d); Entropy = 4.11(a)–(c), 4.15(e) (a foot of τ makes τ supported), 5.13(b) | same hypotheses | none |

## Verified sound

- **Principles.** No route-specific shortcut (every statement is for every environment; no estate, world rules or Galois hypothesis), no re-planned roadmap, no upward or cyclic supply, no algorithm, no `set_option`; the design has no Lean file. No machine path in the README, the plan or the manifest.
- **Sources, all fifteen sampled sections.** OAI26TSF: Section 8.4 (p. 193), Definitions 8.30–8.31 and Example 8.32 (p. 194), Definitions 8.33–8.37 and Example 8.38 (p. 195), Definition 8.39, Theorem 8.40 and Realization (p. 196), the proof (from p. 197), Proposition 8.43 (p. 203), Assumption 8.62 (p. 222): every number and printed page is right. OAI26lib: the definitions of 1.1, 1.2, 2.5, 3.6, 3.7, 3.8, 4.10 and 4.11 were compared with LX/Env.lean, LX/Support.lean and LX/Price.lean line by line (Env, Color, Root, Name, Levels, Key, Spot, Ω, levels, Key.arg, Key.res, First, split; Chart, ctx, read, emb, rate, ht, Key.Legal, Sound, charts, Within, On, Based, Scoped; fast, Chart.q, lead, tax, inc, Row, Trace, tapsAt, feesAt, start, enlarge, w, z, frozen, fee, credit, bill, far, Limit, q, p, Supported, Valid, Good, H, gap, gain, step, Discount, Knows, Live) and agree; the statements Q_mix, continuous_dil, limit_widen, Q_stitch (LX/Mix.lean), union_inc, inc_sub (LX/Neutral.lean), Holds.limit_iff (LX/Limit.lean), Bid (LX/Bid.lean), Trace.May (LX/Tap.lean), start_q, knows_based, good_start, valid_start (LX/Start.lean), manifest_fee, up, cold, bounded, gap_grows, gap_bounded, gain_limit (LX/Gain.lean), Roll.upper, Roll.lower (DT/Roll.lean), far_step, Ready.after, Bid.peel, may_after, Ready.publish, Ready.step_enlarge (LX/Step.lean), H_at, H_frame, H_left, H_right (LX/Entropy.lean), act, act_mul (LX/Shuffle.lean), exists_map_avoiding, exists_fresh, exists_perm (LX/Seat.lean), chart_q, start_price, H_start (LX/Roster.lean) were read with their hypotheses and match the README. All 438 declaration names in the Locators lines occur in the files named.
- **Mathlib at the pin.** `ConvexOn.continuousOn` (Mathlib/Analysis/Convex/Continuous.lean), `ConvexOn.slope_mono_adjacent` (Mathlib/Analysis/Convex/Slope.lean), `tendsto_atTop_ciSup` (Mathlib/Topology/Order/MonotoneConvergence.lean), `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean, for a finite source and injective maps, as 5.12(d) uses it), `Filter.limUnder` (Mathlib/Topology/Defs/Filter.lean), `Filter.bind` (Mathlib/Order/Filter/Defs.lean): all exist with the statements the README gives.
- **Cross-roadmap citations resolved** (at the heads of the open pull requests that add the three suppliers, and on main for the two comparisons). PressureLawsAndTaggedPackets §1.1 scenes; §1.6 reads, tests, Can, ≤, with T ≤ T, S ≤ S + T and pull-backs; §1.7 flows, contexts, Q_c, ent_c, reveals, e of a desk; §1.8 the flow laws, the ready law in the form 2.4(g) uses; §2.2 Probing, whose last two clauses are the cold limit and the cold scaling. PressureLawsAndTaggedPacketsPartII §1.1 sites and core; §1.2 configurations, goodness, record; §1.3 flavours, fees, costs. PressureLawsAndTaggedPacketsPartIV §1.1 clauses (o), (a), (c), (d) (the second and third clauses of (d) are what 3.8(f) and 2.4(e) use); §2.2 clocks, horizon with tick(h) = h, reels, rolls, stocks, ready reels, stations, labs with the law convex, the setup of a kit, and the API bullet on the desk of a ready reel (entropy e(x), ent of f equal to H(f)), which is the identity of slopes of 1.2(a); §2.3(a) the flow laws for the setup of every kit, and §2.3(b) Probing only for a kit with an estate, as Scope and ownership says. ArithmeticTensorProductFormulaPartX §2.5 exists and recalls PressureLawsAndTaggedPacketsPartII §1.13. ConvexAnalysisAndDuality §2.4 (recession functions) and EntropyAndSourceCoding §1.1 (label entropy) are on main and are compared only.
- **Duplication.** No roadmap on main or open states the extended increment, entropy at a foot, the stitch inequality, sound charts, the mixing convexity of a kit or isomorphic reels (searched by object). PressureLawsAndTaggedPacketsPartIV states convexity in one shift and Probing under an estate only, so 2.3(a), 2.3(c), 4.10(a), 5.12(c) and the identity of 5.13 have no second owner.
- Overlap check: read PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartXI, PressureLawsAndTaggedPacketsPartXII; nothing shared (kits, stations and prices are PartIV's and cited; decks are PartV's and another object).
- **Supplier order.** Dependency check:

      candidate: ActivationOfProjectedProducts is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
      depcheck: 109 roadmaps, 498 edges, 0 problem(s)

  Section check on the README as written:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580)
      sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  No UPWARD or CYCLE line. That PartIV is absent from the second output is R01. The plan declares no gap and the README has no "must provide" line. The consumers named (Parts II to V, SimultaneousFeasibilityOfPrices, SimultaneousArithmeticRealization) exist as packages on the board and appear on no `*Needs:*` line.
- **Completeness.** Every section has its hypotheses, a status, a `*Needs:*` line and a Locators line; the 22 Checks were recomputed (values in the table) and each tells the stated object from a named wrong variant. The layers are the roadmap's own: each section needs its predecessors (2.4 needs 2.3 and 1.2; 2.5 needs 2.4; 3.6 needs 2.5; 3.7 needs 3.6; 3.8 needs 3.7; 4.9 needs 3.8; 4.10 and 4.11 need 4.9; 5.13 needs 4.11 and 5.12), so the order is forced.
- Downstream use: convergence (3.7(b)), 8 clauses: environment → 1.1(a); trace and far(τ) → 3.6; sound chart, scoped → 1.2(c); holds on, valid → 3.7; mode → Conventions with PressureLawsAndTaggedPackets §1.7; bill → 3.6(b), through inc (2.5) and q_c (2.4) to Q of the kit's setup (PressureLawsAndTaggedPacketsPartIV §2.2); test value → 3.7; limit → Mathlib `Filter.Tendsto`.
- Downstream use: entropy of a roster (5.13(b)), 6 clauses: context c and ent_c → PressureLawsAndTaggedPackets §1.7; roster and vec_x → 5.13 with batches of 5.12(c); start trace → 3.6(b); foot exact(0, vec_x) → 5.13(b) with 3.7; H → 4.11; D, Z → 1.1(a).
- Downstream use: neutrality (2.5(b)), 5 clauses: sound charts c ⊆ d → 1.2(c); w > 0, z ≥ −w → the statement; T scoped in c → 1.2(c); inc → 2.5; legality (capacity, recovery) → 1.2(b).
- Source independence: 10 passages compared with 2 sources (5.14 items 1, 2, 3, 6, 9, 11 and the locator of 4.15 with OAI26TSF; 1.1(d), 1.2(b), 3.6(a) and 3.7 with the docstrings of OAI26lib), none copied, one echo of five words (N02); largest share OAI26lib, 14 of 15 Locators lines; contents compared with OAI26lib (a set of files, of which each section groups two to six) and with OAI26TSF Section 8.4 (one section, organised by ordered declarations and arenas where the roadmap has one symbol space, charts and traces): independent.
- Research link: the letter supply is the calculus of successive tests of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, Section 8.4 and Theorem 8.40, in the form of that collection's Lean library; the activation inequality read in it (Proposition 8.43 there) serves the collection's results on zeros and ranks of elliptic curves and on Ш. Rests on the README's Summary and on OAI26TSF, read.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib and OAI26TSF (openai/math, unrefereed, read at the commit the manifest names). Field: mathematics. No author of the sources matches the roadmap's author.
- Filed text: 14 sections compared; departures: none. The identity of slopes of filed §2(a) is carried as a citation of PressureLawsAndTaggedPacketsPartIV §2.2, which states it; item 9 of filed §14 is reworded to name the added 4.15; the filed citations follow the suppliers to the ids they have now; the end goal opens the Summary. R02 corrects the mathematics of one sentence of filed §10(d).

## Beyond the filed text

Section 4.15 (padding and disjoint sums of traces), the Checks, the numbering table and the conventions on chosen values, the record of the kit facts owned here, and the boundaries with the planned consumers. 4.15 was checked clause by clause (table above) and is true with the hypothesis on the roots of the two charts.

## Not verifiable

- OAI26lib LX/Enlarge.lean (the locator of 4.9(a)): the file could not be read through the sources service, by the author or by me. What the README says of it was checked only through the files that use it (see the question above).
- The T2 routes of 2.3(a), 2.3(c), 5.12(c) and the identity of 5.13 were checked for the existence and the statements of the declarations they name, not step by step: the detailed proofs are the library's, which nothing here builds.
- No Lean file exists at the design stage; nothing was elaborated (this lane does not elaborate).

## Source issues

- none

## For the human reviewers

- The headline clause on disjoint sums of traces (4.15, Summary) is not in the Lean development: OAI26TSF Theorem 8.40(3) states it, the library has the start-trace case only (LX/Step.lean, Ready.step_enlarge), and the README proves it by a written route.
- The plan's proposed Lean names (for example `Env.Name.arg_inj`, `Env.Trace.bill_stitch`, `Env.Roster.H_start`) are the declaration names of openai/math, lean/OAI/NumberTheory/EllipticRank/LEX (Apache-2.0 per the manifest's version note); the package's Lean file will be modelled on that formalisation.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6339092ac9a206f7b4d80b4673acdd403e6f2a57", "job": "REV-DESIGN-ActivationOfProjectedProducts", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
