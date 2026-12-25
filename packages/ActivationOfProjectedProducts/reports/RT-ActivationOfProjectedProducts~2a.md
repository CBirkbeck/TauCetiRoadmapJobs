<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45319#issuecomment-8070612888 -->
Red team round 2 pass a (claude) of fe06c9b

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails for section 4.15 only: padding and disjoint sums of traces, with headline clause 4.15(e), are defined and proved by the roadmap ("written here"), the Lean development (openai/math at 25d68c0) has no sum of two traces, and the only source is Theorem 8.40(3) of OAI26TSF, an unrefereed OpenAI Math Release preprint (2026). Everything else is carried by that Lean development (maintainers' decision 1, "Roadmaps whose headline targets"). Field: number theory. No author name matches.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 18 passages compared with 2 sources (8 with OAI26TSF Section 8.4: items 2, 3, 6, 9 and 11 of 5.14, the locator sentence of 4.15, the Boundaries sentence on realization, the Summary; 10 with library docstrings: the definitions of 1.1(d), 1.2(b), (c), 3.6(a), 3.8 (discounts, knowledge), 4.9(a), 4.10 (step, publication), 4.11), none shared beyond a forced phrase of under six words; largest share OAI26lib, 96 of about 116 locators; contents compared with the file list of the library's folder EllipticRank/LEX (it has no table of contents) and with OAI26TSF Section 8.4: independent, the order of the sections being forced by the needs 2.5 on 2.4 on 2.3, 3.7 on 3.6, 4.10 on 4.9 and 5.13 on 5.12.

**Research link:** the letter supply is the calculus of successive tests of OpenAI (2026), OAI26TSF Section 8.4 (Definitions 8.30–8.39, Theorem 8.40), in which that collection states its activation inequality (Proposition 8.43), used toward finiteness of Tate–Shafarevich groups. Rests on the README's Summary and on OAI26TSF as read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: section 4.15 (disjoint sums of traces), a clause of the fourth headline, is the roadmap's own, in neither the Lean development nor a refereed source. That flag is for the maintainers and is not a finding. No finding; two small corrections and four format notes, none blocking. Every finding and note of round 1 is repaired at this head and no repair introduced an error. For this round I compared every clause of 1.1–5.13 with the declaration of the formal library it names (statement against statement, at commit 25d68c0), recomputed all 23 Checks, checked the written route of 4.15 step by step, opened every cited supplier section at its open head and every manuscript locator on its printed page.

Source independence: 18 passages compared with 2 sources (8 with OAI26TSF Section 8.4: items 2, 3, 6, 9 and 11 of 5.14, the locator sentence of 4.15, the Boundaries sentence on realization, the Summary; 10 with library docstrings: the definitions of 1.1(d), 1.2(b), (c), 3.6(a), 3.8 (discounts, knowledge), 4.9(a), 4.10 (step, publication), 4.11), none shared beyond a forced phrase of under six words; largest share OAI26lib, 96 of about 116 locators; contents compared with the file list of the library's folder EllipticRank/LEX (it has no table of contents) and with OAI26TSF Section 8.4: independent, the order of the sections being forced by the needs 2.5 on 2.4 on 2.3, 3.7 on 3.6, 4.10 on 4.9 and 5.13 on 5.12.

Research link: the letter supply is the calculus of successive tests of OpenAI (2026), OAI26TSF Section 8.4 (Definitions 8.30–8.39, Theorem 8.40), in which that collection states its activation inequality (Proposition 8.43), used toward finiteness of Tate–Shafarevich groups. Rests on the README's Summary and on OAI26TSF as read.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for section 4.15 only: padding and disjoint sums of traces, with headline clause 4.15(e), are defined and proved by the roadmap ("written here"), the Lean development (openai/math at 25d68c0) has no sum of two traces, and the only source is Theorem 8.40(3) of OAI26TSF, an unrefereed OpenAI Math Release preprint (2026). Everything else is carried by that Lean development (maintainers' decision 1, "Roadmaps whose headline targets"). Field: number theory. No author name matches.

## Round 1, finding by finding

- **Pass b, F01 (P2), the generator of stitched tests: repaired.** 2.3(d) (line 137) now reads "contains the one-read test {(d + e, ℓ, f)} whenever X can read (d, ℓ, f) and exact(e, f) ≤ Y, the read (d, ℓ, f) being of either kind (ℓ a probe label, or ℓ the exact kind, when the read is exact(d, f) and the one-read test is exact(d + e, f))", and the Conventions (line 36) fix the triple once: "A read is written (d, ℓ, f): its depth d, its map f and its kind ℓ, which is a probe label or the exact kind". This is the library's generator (LX/Stitch.lean, the constructor `give` of `Stitch`, whose band is the exact kind or a probe label). Tested on the instance that refuted the old text: X = exact(d, f), Y = exact(e, f) give exact(d + e, f), and at cold with starts 0 both sides of the stitch inequality are (d + e)·ent_c(f). The route of 3.6(ii) (line 264) now writes λ for the linear depth, so ℓ has one meaning in the file.
- **Pass a, C01, a second statement of stitching at an open head: repaired on this side.** The last bullet of Boundaries (line 629) says the definition and the closure laws are owned here for tests on any type. At its open head SimultaneousFeasibilityOfPrices §1.21 now says that its section belongs in Layer 2 of this roadmap and that every second test it stitches with is exact, so 2.3(d) covers its uses.
- **Pass b, C01, the letters of 2.3(a): repaired.** Line 131 has "starts g, h (families of reals on the desks of c, unrelated to the shifts)" and "each triple with its own R, a and b"; the library's `Q_mix` (LX/Mix.lean) quantifies the starts separately, as the text now does.
- **Pass b, C02, the locators of 4.9(d): repaired.** Line 375 names, for (d), bill_union, Limit.enlarge, Valid.enlarge, Valid.enlarge_q, good_iff, Good.enlarge, Good.enlarge_p, Valid.spectate and Good.spectate; each is declared in LX/Enlarge.lean with the hypotheses of (d) (disjoint roots, τ supported, X and Y based).
- **Pass b, N01, the needs of 5.12: repaired.** Line 522 lists PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3, and the Dependencies paragraph (line 590) says that clause (c) is the one that needs them. §1.2 there defines goodness and §1.3 the flavours.
- **Pass a, N01 and pass b, N02, the numbering bullet: repaired, with other words than proposed.** Line 22 reads "The family's numbering gives the sections of this roadmap the numbers §1–§14; other roadmaps cite them by the ids used here." Both halves are true: the open heads of ActivationOfProjectedProductsPartV and SimultaneousFeasibilityOfPricesPartIII and PartIV cite `§2.3(d)`, `§3.7(b)` and the like, and SimultaneousFeasibilityOfPricesPartIII says of them "minor id = the number the family cites it by".
- **Pass a, N02, the left sides of 5.13(c): repaired.** Line 545 writes p_(τ+{root y})(C + exact(t, sym_y)) and q_(τ+{root y})(v, T + exact(t, sym_y)), the statements of `add_p` and `add_q` in LX/Deploy.lean.

No repair introduced a new error. One residue of the change of letters is N03 below.

## C01 — The consumer list gives two consumers other sections than their open heads cite

A reader who uses the list under Downstream consumers to see what a change to a section touches is misled in two places. For ActivationOfProjectedProductsPartII the list (line 595) says "4.9–4.11"; its open head cites 4.9 and 4.11 and never 4.10 (its Conventions list the sections it cites, and its supplier contract names §§1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.11 and 5.12). For Part III of SimultaneousArithmeticRealization the list (line 600) says "1.2, 4.9, 4.11, 5.12 and 5.13"; its open head lists §§1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 5.12 and 5.13 in its supplier contract. The other entries I could read (Part V; SimultaneousFeasibilityOfPricesPartIII and PartIV; SimultaneousArithmeticRealizationPartII and PartIV) agree with their heads. Would write "4.9 and 4.11" in the first and the twelve sections in the second.

## C02 — The fact on a lab's price of isomorphic reels is stated for "a run", a word no text defines

The scope section says the roadmap owns the prices of isomorphic reels (5.12(c)), and the route of 5.13 uses "the lab's price is the same on isomorphic reels (5.12(c))". In 5.12 that fact stands only in the route of (c) (line 519): "for a lab and y a run, the lab's price of x at t∘e is its price of y at t". Neither this roadmap nor PressureLawsAndTaggedPackets nor PressureLawsAndTaggedPacketsPartIV says what a run is, so an implementer cannot tell for which reels the fact is claimed. In the library (DT/Run.lean) `Run` is a roll with an anchor condition at every sufficiently low anchor; `Ready.run` and `Ready.run_start` make every ready reel, and every ready reel placed at a start, a run, and `rig_run` (DT/Kit.lean) makes every rig one, which is the case 5.13 uses. A clause such as "y a run, that is a roll anchored at all low anchors (DT/Run.lean, Run); ready reels, ready reels placed at a start and rigs are runs" would close it. The statement (c) itself and 5.13 are unaffected.

## N01 — "its §2.3(a)" and "its §2.3(b)" stand beside this roadmap's own 2.3(a)

In the scope paragraph on the four facts about every kit (line 612) the shorthand "its §2.3(b)" and "its §2.3(a)" means PressureLawsAndTaggedPacketsPartIV, and the same sentence ends "2.3(a) here". The full name before each sign removes the doubt; the same shorthand is used in the Conventions (line 37) and in the list of what is cited (lines 615–616).

## N02 — Two needs lines omit earlier sections that their text names

The second Check of 4.15 (line 488) computes with 2.4(g), and the needs line of 4.15 (line 479) does not list 2.4. Items 1, 3 and 7 of 5.14 name 1.1, 3.6 and 2.4, and its needs line (line 578) lists none of them. All are earlier sections, so no cycle arises.

## N03 — In 2.3(d) the letters a, b are reals in one sentence and starts in the next

Line 137: "(a + b)∗T is stitched from a∗T and b∗solid(T) for all reals a, b" is followed by the stitch inequality "for all starts a, b". Other letters for the starts (g, h, as in (a) since the repair) would match.

## N04 — The second Check of 2.4 cites clause (a) for a fact that (a) does not state

Line 199 concludes q_({p})(v, 1, exact(0, sym_p)) = 0 "by (a) and the law empty". Clause (a) compares tests without the reveals; the fact used is that a test below the reveals costs nothing (PressureLawsAndTaggedPacketsPartIV §1.1(a)), which the first Check of 2.3 cites correctly. The value 0 is right.

## Verified sound

Counts: 0 declarations in `Suggested.lean`; 15 sections read whole (1.1–5.13 with statements, 4.15, and the comparison 5.14), with the Conventions, the consumer list, the scope section and the supplier contracts; 16 manuscript locators verified on their printed pages; 96 library file citations in 44 files, with every declaration name of the Locators lines found in its file; 23 Checks recomputed; 22 supplier citations, 7 consumer contracts and 2 compared-only sections opened.

**Declarations of `Suggested.lean`.** None: the file has its module docstring and an empty namespace. No signature exists, so there is no elaborated type to set against the README; I ran no Lean. The docstring names four headlines and the further deep results with the carriers each lacks.

**Headline theorems.** Neutrality (2.5(b)); convergence (3.7(b)); savings and steps (4.10(b), (d)); entropy at a foot (4.11(a)–(c), 4.15(e), 5.13(b)). Each is a statement about the cost of the setup of a kit. The pinned Tau Ceti has no structure of a kit, a reel, a scene or a station and no stitching of tests (searched by object), and Mathlib has none, so no headline is statable; nothing stands in their place, and nothing is padding.

**README against the formal library.** For each clause I opened the declaration and compared hypotheses and conclusion.

| section | library declarations compared (file) | result |
| --- | --- | --- |
| 1.1 | Env, Color, Name, Levels, Key, Spot, Ω, levels, Key.arg, Key.res, First, split (LX/Env.lean) | same; First ranges over names of the same kind, as (d) says |
| 1.2 | Uses, Chart.ctx, emb, rate, ht, Key.Legal, Chart.Sound, charts, Within, On, Based, Scoped (LX/Support.lean) | same; capacity compares ent with the slope of the pad, recovery is for all u, d |
| 2.3 | Mix, Q_mix, continuous_dil, mix_stitch, limit_widen, Q_stitch (LX/Mix.lean); Stitch with up, pull, shift, sum (LX/Stitch.lean); Stitch.dil (0 ≤ a), pair, parallel, stitch_dil (LX/Stamp.lean) | same |
| 2.4, 2.5 | Chart.q, lead, tax, inc (LX/Price.lean) | same |
| 3.6 | fast, Row, Trace, tapsAt, feesAt, w, z, frozen, fee, credit, bill, far (LX/Price.lean) | same |
| 3.7 | Limit, q, Supported, Valid, Good (LX/Price.lean); Holds, bill_stable, limit_iff, unique, converge_bill, retime, at_zero, scale (LX/Limit.lean) | same |
| 3.8 | Discount, Knows, Live (LX/Price.lean); May (LX/Tap.lean); every lemma of LX/Bid.lean, LX/Knowledge.lean and LX/Declare.lean | same; Valid.stitch needs X valid, which "For X valid at v" supplies |
| 4.9 | Extends, of_prolog, extends_start, bill_union, Limit.enlarge, Valid.enlarge_q, good_iff, spectate (LX/Enlarge.lean); roots_inc, bill_start, start_q, knows_roots, live_on, knows_based, good_start, valid_start (LX/Start.lean) | same |
| 4.10 | gap, gain, step (LX/Price.lean); up, cold, bounded, the gap lemmas (LX/Gain.lean); Ready, order, charge, bonus, bill_step, Ready.after, Bid.peel, may_after, Ready.publish, the enlarge lemmas (LX/Step.lean) | same; Bid.peel has no sign condition on s, as (d) |
| 4.11 | H (LX/Price.lean); every lemma of LX/Entropy.lean | same |
| 5.12 | Perm, act, act_mul, first, split, act_congr (LX/Shuffle.lean); rename, act_emb, Q_chart, On.perm, eventually_chart (LX/RenameChart.lean); Code, Seat, Batch, exists_map_avoiding, exists_fresh, exists_perm (LX/Seat.lean) | same |
| 5.13 | atQ, chart_q, start_raw, start_price, good_vec, starts_zero, H_start (LX/Roster.lean); the one-desk and family rosters (LX/Deploy.lean) | same |
| 4.15 | no counterpart: the only operations giving a trace are start, enlarge, step (LX/Price.lean) and the permuted trace (LX/Relabel.lean) | "written here" is right |

**Adversarial pass.** One row per statement; e, e′ are rates, Σe the sum over the roots of s.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(i)–(iii) | constant f at levels 0 and 1; c = ∅; u ∩ v | the constant name has argument f at both levels; f uses ∅ iff constant; the point equal to x on u and y elsewhere agrees with x on u, y on v | hold | none |
| 1.2(i), Checks | {a} alone; illegal a with #Pad ≥ 2 | arg_a would use {a} ∩ (level ≤ n) = ∅, so be constant; every chart pad_a uses contains a | hold | none |
| 1.2(iii) | s = ∅ | a sound chart without roots is empty, so arg_a constant and a not legal: the clause is vacuous, not false | holds | none |
| 2.3(a), (b) | one desk at cold, R = exact(0, id), shifts 0, 2, s = 1/2, starts 0, slope log 2 | 0.693147 ≤ (0 + 1.386294)/2 = 0.693147 | hold | none |
| 2.3(c) | w = 0 | Q(cold, 0, Y@0) = 0 = 0·Q(cold, b, Y) | holds | none |
| 2.3(d) | X = exact(2, f), Y = exact(3, f), ent = log 2; X = 0; dilation r = 0; route at w = 4 | 5 log 2 = 3.465736 on both sides; 0 reads only constants; 0∗X reads exact(0, f) when X reads exact(d, f); (3/4)(d/(3/4)) + (1/4)(4e) = d + e | holds | none |
| 2.3 Checks | d ≤ 0, d ≥ 0; d, e ≥ 0 | max(d, 0)·ent; (d + e)·ent on both sides | hold | none |
| 2.4(e), (f) | u = d; z = d; z > d | bound 0; slope on [u, d] ≥ r, hence on [d, z]; upper bound needs z ≥ u and e_c(f) ≤ r | hold | none |
| 2.4(g), (h), Checks | D = 2, Z = 4, slope log 2; u = 1, d = 0; c = ∅ | 2·log 2/4 = 0.346574 (Z/D would give 1.386294); cost 0 against −0.693147; no desk | hold | N04 |
| 2.5(b), route, Check | declaration a added to c, starts −2w; {r} ⊇ ∅ | q_d(T + pad at −w) = q_c(T) + w·e(a); with 2.4(f) at u = −2w, d = −w: q_c(T) + (z + 2w)·e(a), the tax; root: w·e(r) − w·e(r) = 0, a tax 2w·e(r) would give −0.693147 | holds | none |
| 3.6(a), Check | fast(2); rest of fast(n + 1) | {κ(0) ≤ κ(1)} eventual, {κ(1) ≤ κ(0)} not; the image of fast(n + 1) under rest is fast(n) | holds | none |
| 3.6(ii), (iii) | credit at v; r = 0 | credit(v) once on each side, credit(cold) = 0; tax and fee linear in (w, z, κ(j)); bill(cold, 0∗T, 0) = 0 | hold | none |
| 3.7(b)–(d), Check | T@0 from T and (−1)∗solid(T); r = 0; start(s) | bill(T@0) ≤ bill(T) + β; p(X@0) = 0; value d·Σe, 0 at d = 0 | hold | none |
| 3.8(a) last clause, (b) transfer | B ≤ T; Limit(v, Y, a) with discounts both ways | B + T ≤ T; on a chart where τ holds, bills agree on larger charts (2.5(b)), so the distance from a is at most 2δ eventually for every δ | hold | none |
| 3.8(f) | Lipschitz from a to b; pad at d | growth bound with x = D(b − a), divided by Z; exact(d, res_a) ≤ exact(z, res_a) once z ≥ d | hold | none |
| 4.9(b), Checks | start({r}), e(r) > 0 | bill of 0 is −w·e(r) → −∞; value of exact(0) + exact(1) is 0 + e(r), so fee 0 would bid 0 < e(r); fee e(r) by Lipschitz | hold | none |
| 4.10(a), (b) | constant b; 0 ≤ a ≤ a + t | (#(K → ℂ)·fees + P_v(0))/Z; gap((a + t)∗A) ≥ (a + t)p(A) − q(v, a∗A) − t·p(A) = gap(a∗A) | hold | none |
| 4.10(c), (d), Checks | cons(s, κ); start(s), A = roots(s, 1), B = 0; illegal a on start(∅) | frozen s∗A + frozen_τ(κ), fee + s·charge; charge Σe, gap 0, bill of 0 after the step → 0; A not based on ∅, so not ready | hold | none |
| 4.11(a)–(d), Checks | d = 0; constant f; roots of rates log 2, log 3 | 0; 0; H(sym_r) = e(r), tuple log 6 = 1.791759 | hold | none |
| 4.15(a) | pad(start(s)) at (d, w, z, …); junk values | frozen d∗0 = 0, fee d·0 + w·Σe; the two Limit predicates coincide, so the chosen values agree where no limit exists | holds | none |
| 4.15(b), Check | c = d = {r, r′}, X = Y = exact(0, sym_r), w = 1 | inc = (2w·e + w·e′) − (w·e + w·e′) = w·e; left −w·e′ = −1.098612; right w·e − w·e′ = −0.405465 | hypothesis needed, as stated | N02 |
| 4.15(c)–(e) | charts c within roots(τ), d within roots(σ); order(A + C, B + D) | bill on c ∪ d is the sum; order = order(A, B) + order(C, D), so charge and gaps add and the limits of gaps add; H: p_τ(A@0 + exact(1, f)) + p_σ(C@0) = H_τ(A, f) + 0 | hold | none |
| 4.15(f) | σ = pad^m(start(s)), pair (0, C); m = 0 | rows (A_j + 0, fee_j + 0); charge p(C@0) = 0, gap 0, step is pad^(m+1)(start(s)); start(s) ⊕ start(t) = start(s ∪ t) | holds | none |
| 5.12(a), Check | π = (0 1), ρ = (1 2), ω(c, i) = i, at (c, 1) | act_(πρ) gives 2 = act_ρ∘act_π; act_π∘act_ρ gives 0 | holds | none |
| 5.12(b), (d) | p ∉ c; I = ∅ | default symbol at πp is that at p (same alphabet); π = 1 | hold | none |
| 5.13(a), (b), Check | one desk at cold, T = exact(t, id), t ≥ s and t < s | (t − s)·rate + s·rate = t·rate; 0 + s·rate; both the value of exact(max(s, t), sym); H(id) = rate(d) | hold | none |

**Supplier citations** (each section opened at the open head that adds the roadmap: PressureLawsAndTaggedPackets at 4300cfd, PartII at b8bf580, PartIV at 9924448).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | scenes |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | costs over (S, K), flavours cold, fin(v), arch(σ) |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | kits; a station is a ready reel on a finite nonempty set with onto port |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | yes | yes | Can: a read T can make is determined by exact reads, or is a probe of T or a difference of two |
| 1.2 | PressureLawsAndTaggedPackets §1.7 | yes | yes | contexts, Q_c, ent_c = Q_c(none, 0, exact at depth 1), e of a desk |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | "The desk of a ready reel": entropy e(x), ent of f equal to H(f) |
| 2.3 | PressureLawsAndTaggedPackets §1.6 | yes | yes | reads of either kind; determination at depths ≥ d, kept by dilations r ≥ 0 |
| 2.3 | PressureLawsAndTaggedPackets §1.7 | yes | yes | Q_c, ent_c |
| 2.3 | PressureLawsAndTaggedPackets §1.8 | yes | yes | the law mono |
| 2.3 | PressureLawsAndTaggedPackets §2.2 | yes | yes | the last two clauses of Probing are the cold limit and the cold scaling |
| 2.3 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | configurations, Mix_t, scale, goodness |
| 2.3 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | fees, total |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (a): a test below the reveals costs 0 |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | lab law convex, mounted price, lab's price, cost of the setup, cold price of a roll under 0 |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | (a) flow laws for every kit; (b) Probing only with an estate |
| 2.4 | PressureLawsAndTaggedPackets §1.8 | yes | yes | empty, mono, prod, reindex, ready |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (d), third clause, with x = D(d − u) ≥ 0 |
| 3.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | clocks, cons, rest, horizon with tick(h) = h, slow finer than atTop |
| 3.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (d), second clause, with x = D(b − a) |
| 4.10 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes | core(r) = (r, 0); record(p, f), goodness; fees total over sensors |
| 4.10 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2 | yes | yes | (c) shift invariance; products of ready reels are ready; prices of rolls |
| 5.12 | PressureLawsAndTaggedPackets §1.8; PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3; PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | reindex; good configurations, flavours; reels, stocks, ready reels, heights |
| 5.13 | PressureLawsAndTaggedPackets §1.7; PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2 | yes | yes | reveals, ent_c; (a): u ≤ t + reveals(s) is absorbed; the rig |

Compared only, on main: ConvexAnalysisAndDuality §2.4 (Recession functions) and EntropyAndSourceCoding §1.1 exist. Other names: PressureLawsAndTaggedPackets §1.10 (batches) and §2.1 (world rules, tag rule), PressureLawsAndTaggedPacketsPartII §1.13, ArithmeticTensorProductFormulaPartX §2.5 and the decks of PressureLawsAndTaggedPacketsPartV exist. Boundaries: SimultaneousArithmeticRealizationPartIII states the realization of a live signal with the height bound, and SimultaneousFeasibilityOfPricesPartIII the invariance under permutations and the thawing, at their open heads. ActivationOfProjectedProductsPartIII cites no section of this roadmap, as the consumer list says.

**Mathlib at the pin.** `ConvexOn.continuousOn` (Mathlib/Analysis/Convex/Continuous.lean, open set), `ConvexOn.slope_mono_adjacent` (Mathlib/Analysis/Convex/Slope.lean), `tendsto_atTop_ciSup` (Mathlib/Topology/Order/MonotoneConvergence.lean, monotone and bounded above), `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean, finite source, both maps injective), `Filter.limUnder`, `Filter.bind`: present with the statements the supplier contracts give. The two imported modules exist.

**Sources.** OAI26TSF: Section 8.4 on p. 193 (OAI26TSF line 9597); Definitions 8.30, 8.31 and Example 8.32 on p. 194 (lines 9642–9656); Definitions 8.33–8.37 and Example 8.38 on p. 195 (lines 9669–9718); Definition 8.39, Theorem 8.40 with (1)–(3) and Realization on p. 196 (lines 9730–9769); the proof from p. 197 (line 9795); Proposition 8.43 on p. 203 (line 10117); Assumption 8.62 on p. 222 (line 11094); page numbers read from the running heads. Items 1–5 and 7–11 of 5.14 agree with the text; of item 6 I checked the first half (the nonzero-depth reads in both terms, Definition 8.37).

**Checks run.** Dependency check: `depcheck: 134 roadmaps, 646 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)` and `sections: 0 finding(s)`.

**Policy.** The pull request changes only the package folder; the package adds nothing to a supplier (no addition is recorded and the plan declares none); no gap, no pull-request number, no machine path, no `lemma`, no `set_option`, no algorithm in the README or the Lean file. Every section has a needs line and a locator line; every list of another roadmap's sections on a needs line or in a Dependencies paragraph carries the full name and `§§`. The roadmap is new, so there is nothing on main to compare it with as a record.

Filed text: 14 sections compared; departures: none

The scope, status, notation and "Why it matters" paragraphs of the filed text (board issue 41530) were compared as well. Section 2(a)'s identity of slopes is carried as the citation of PressureLawsAndTaggedPacketsPartIV §2.2, which states it. Section 10(d) is carried as corrected by F02 of the first design review (readiness in the publication clause), which the library's `Ready.publish` and the second Check of 4.10 bear out. Sections 3(a), 3(d), 6, 9, 12 and 13 carry the rewordings of the round-1 repair, each the same statement. Item 9 of section 14 names 4.15, which is beyond the filed text and was checked above as a statement.

## Not verifiable

- The consumer lines for ActivationOfProjectedProductsPartIV, the base SimultaneousArithmeticRealization and SimultaneousFeasibilityOfPricesPartII: the first two have no README I was given, and the third cites this roadmap once, in words, with no section sign.
- The proofs behind the T2 clauses (2.3(a), (c), 4.10(a), 5.12(c), the identity of rig prices of 5.13) are the library's. I read the statements of the declarations the routes name (among them Roll.upper, Roll.lower, Q_mix, limit_widen, bounded, pay_iso, chart_q) and built nothing.
- The second half of item 6 of 5.14 (that the proof of Theorem 8.40 rewrites the local value in the form of 4.10(c)): I did not read the proof far enough to confirm it.
- Ownership against board packages other than the open pull requests listed to this pass: not checked. Against main and the open heads: checked by object (stitching, mixtures, the iterated filter, cold limit, rigs, isomorphic reels, sums of traces); the one overlap is the stitching of round 1.

## Source issues

- none

## For the human reviewers

- Scope: 4.15 (README lines 453–488) defines pad(τ) and τ ⊕ σ and proves (a)–(f) by a written route; the library at 25d68c0 has no sum of two traces; the Summary's fourth headline includes 4.15(e).
- Licence: OAI26TSF and OAI26lib come from openai/math under Apache-2.0 with the appendix's copyright placeholder unfilled (filed text, licence field). The README restates library definitions in its own words; `Suggested.lean` declares nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fe06c9b33f6d6b1207e175a8fc36a5839febdead", "job": "RT-ActivationOfProjectedProducts~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x27"} -->
