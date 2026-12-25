<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45319#issuecomment-8067990039 -->
Review (claude) of 3468cce

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources (items 2, 3, 5, 6, 9 and 11 of 5.14 and the locator sentence of 4.15 with OAI26TSF Definitions 8.30–8.37, Theorem 8.40(3) and p. 193; 1.2(b), 3.6(a), 3.7, 3.8 and 4.10 with the docstrings of OAI26lib LX/Support.lean and LX/Price.lean), none shared beyond two- or three-word runs the mathematics forces; largest share OAI26lib, 96 of 103 locators; contents compared with OAI26lib (a set of files with no table of contents; each section groups two to six files in the order the needs lines 1.1 → 1.2 → 2.3 → 2.4 → 2.5 → 3.6 → 3.7 → 3.8 → 4.9 → 4.10 → 4.11 force) and with OAI26TSF Section 8.4 (one unsubdivided section): independent.

**Research link:** the letter supply is the calculus of successive tests of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, Section 8.4 and Theorem 8.40, as that collection's Lean library formalises it; the activation inequality read in it serves the collection's results on zeros and ranks of elliptic curves and on Ш. Rests on the README's Summary and on OAI26TSF, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib and OAI26TSF (openai/math, unrefereed; venue read from the manifest and the texts at the commit named). Field: mathematics (number theory). No source author matches the roadmap's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis, no unowned prerequisite and no departure from the filed text. Every definition and statement I sampled agrees with the formal library at the declarations the README names, every supplier section exists at its head and states what is used, and the one section written here without a library counterpart (4.15, disjoint sums of traces) follows from the earlier sections by the route given. There are one small correction and two format notes, none blocking. `Suggested.lean` states nothing, correctly: no headline is statable at the pins.

## C01 — The second Check of 2.4 derives the zero cost of a read below the start from "(a) and the law empty", which do not give it

A reader who follows the pointer finds that clause (a) of 2.4 compares q on tests ordered by ≤, and exact(0, sym_p) ≤ 0 is false (the empty test determines no nonconstant map), so (a) with q(0) = 0 does not yield q_({p})(v, 1, exact(0, sym_p)) = 0. The value 0 itself is right: the read at depth 0 lies below the reveals of the start D·1, and PressureLawsAndTaggedPacketsPartIV §1.1(a) states that t ≤ reveals(s) gives Q(v, s, t) = 0 (equivalently the law mono of PressureLawsAndTaggedPackets §1.8 with u = 0, and nonnegativity). The first Check of 2.3 cites exactly that clause for the same step.

The smallest change: in the Check "The ready identity needs u ≤ d" replace "by (a) and the law empty" by "by PressureLawsAndTaggedPacketsPartIV §1.1(a)". The computed values (0 against −log 2 ≈ −0.693147) stand.

## N01 — In 2.3(a) the letters a, b name the real shifts of a mixture and, in the next sentence, the starts

The definition of an s-mixture uses reals a, b for the shifts of R; the inequality then takes "starts a, b", which are families indexed by the desks and are unrelated to those shifts (in the library the two are separate arguments of the statement). Other letters for the starts would remove the false impression that they are tied.

## N02 — In 1.2(b) "e(pad_k)" is the slope of the station, while e(a) of the same declaration is its rate

1.2(a) gives e two meanings (slope on stations, rate on spots), and the capacity clause compares an unscaled ent with the unscaled slope e(pad_k); a reader who takes it for the rate e(a) is off by the factor D/Z (½ at D = 2, Z = 4). A word in the clause ("the slope e(pad_k) of the station, not the rate e(a)") would settle it; the conversion in the route of 2.5(b) ("capacity gives e_d(res_a) ≤ e(a)") is right as it stands.

## The adversarial pass

Values computed by hand; "library" means the declaration opened in the cached text of OAI26lib at commit 25d68c0.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(c), (d) definitions | against library Env.lean (Name, Levels, Key, Spot.level, Ω, Key.arg, Key.res, First, split) | Levels(n) = root symbols × pads of names of level i < n; declaration (n, k, b) has level n + 1; First asks f nonconstant, argument f, minimal level; split is a constant when no first name | README = library | none |
| 1.1(i) | two constant names at levels 0 and 1 | same argument, different levels: equality only inside one level; constant f has no first name, split constant | true | none |
| 1.1(ii) | c = ∅ | f uses ∅ iff constant (Ω nonempty); level sup over ∅ is 0, the constant name | true | none |
| 1.1(iii) intersections | x, y agreeing on u ∩ v; z = x on u, y elsewhere | z = x on u; on v ∩ u, z = x = y; on v ∖ u, z = y; so f(x) = f(z) = f(y) | true for arbitrary u, v | none |
| 1.2(b) legality | against library Support.lean (Key.Legal) | nonconstant argument; raw height 0; capacity ent(res∘emb) ≤ raw slope; recovery with all starts u | README = library | N02 |
| 1.2(i) | chart of declarations only, a of least level n + 1 | arg_a uses c ∩ {level ≤ n} = ∅, hence constant, against legality; so a root exists; c ∩ d sound with no root is ∅ | true | none |
| 1.2 Check 2 | illegal a, #Pad_k = 2 | points differing only at a have different pads: every chart pad_a uses contains a; no sound chart does | pad_a supported nowhere | none |
| 2.3(a)–(d) | against library Mix.lean (Mix, Q_mix, continuous_dil, limit_widen, Q_stitch), Stitch.lean, Stamp.lean (stitch_dil) | Q_mix asks s ∈ [0, 1]; stitch_dil has no sign condition on a, b; Stitch.dil asks r ≥ 0; Q_stitch: Q(v, a + b, T) ≤ Q(v, a, X) + Q(none, b, Y) | README = library | N01 |
| 2.3(d) route | read (d + e, ℓ, f), w > 1, p = 1 − 1/w | (1 − 1/w)(d/p) + (1/w)(we) = d + e; starts p·(a/p) + (1/w)(wb) = a + b | mixture of the right depth and start | none |
| 2.3 Checks | one read at cold, starts 0 | Q = max(d, 0)·ent; stitch: (d + e)·ent on both sides for d, e ≥ 0 | sharp | none |
| 2.4(e) | PartIV §1.1(d), third clause, u′ = exact(Dd, f∘emb_c), x = D(d − u) ≥ 0 | u′ shifted by −x = exact(Du, ·) ≤ reveals(Du); bound D(d − u)·ent, over Z: (d − u)·e_c(f) | true, needs u ≤ d | none |
| 2.4(f) | φ(x) = q(T + exact(x, f)), u < d ≤ z | φ(u) ≤ q(T); slope on [u, d] ≥ r; slope on [d, z] ≥ r; φ(z) ≥ q(T) + (d − u)r + (z − d)r; upper bound by (e) and e_c(f) ≤ r | equality (z − u)r | none |
| 2.4(g) and Checks | D = 2, Z = 4, slope log 2; u = 1, d = 0 | rate = 2·0.693147/4 = 0.346574; variant Z/D gives 1.386294; at u = 1 > d = 0 true value 0, formula −0.693147 | true, u ≤ d needed | C01 (pointer only) |
| 2.5 definitions | against library Price.lean (Spot.lead, Spot.tax, Chart.inc) | root: read at −w, tax w·e; declaration: residual at z, tax (z + 2w)·e; all starts −2w | README = library | none |
| 2.5(b) neutrality (headline) | one root: 2.4(h), b = −w; one declaration: 2.4(f) with u = −2w, d = −w, r = e(a) | root: q rises by (−w + 2w)e = tax; declaration: hypothesis q_d(T) + w·e(a) ≤ q_d(T + exact(−w, res_a)) from the free pad; conclusion rise (z + 2w)e(a) = tax | true; w > 0 used for u < d, −w ≤ z for d ≤ z | none |
| 2.5 Check | {r}, T = 0, w = 1, e = log 2 | inc = 0.693147 − 0.693147 = 0 = inc_∅; tax 2w·e would give −0.693147 | true | none |
| 3.6(a) fast | library Price.lean (fast), Fast.lean; fast(2) | fast(n + 1) = atTop.bind (d ↦ map (cons d) fast(n)); {κ(0) ≤ κ(1)} eventual, {κ(1) ≤ κ(0)} not | κ(n − 1) innermost | none |
| 3.6(b) bill | library Price.lean (tapsAt, w, z, fee, credit, bill, far) | newest row scaled by κ(0); w = κ(m), z = κ(m + 1); far = fast(m + 2) | README = library | none |
| 3.6(ii) | κ + y | origin −2w(κ) − 2w(y); lead depths, taxes and fees additive; credit(cold) = 0 | true | none |
| 3.7(b) convergence (headline) | a = 1, b = −1 and a = 1, b = 0 in (a + b)∗T | T@0 from T and (−1)∗solid(T): eventual lower bound −1 − β; T from T and solid(T)@0: bill(T, κ) ≤ bill(T, y) + o(1); so bill → inf and inf ≤ every bill | true; library converge_bill has both conclusions | none |
| 3.7 Check | start(s), rates log 2, log 3, d = 3 | 3·1.791759 = 5.375278 | homogeneous | none |
| 3.8 definitions | library Bid.lean (Bid), Price.lean (Discount, Knows, Live), Tap.lean (May) | May X Y fee = Discount(Y + X, Y, fee) at every mode; Knows has the basing clause for every s ⊇ roots(τ) | README = library | none |
| 3.8(c) compositions | A to B at x, C to B + A at y | bill(B + C + T) ≤ bill(B + A + C + T) ≤ bill(B + A + T) + δ₂ ≤ bill(B + T) + δ₁ + δ₂ | true | none |
| 3.8(f) Lipschitz | PartIV §1.1(d), second clause, x = D(b − a) | fee (b − a)·e_c(f) ≤ (b − a)x after division by Z | true, a ≤ b needed | none |
| 4.9(b) | w ≥ 0; w ≥ −min t | inc_R(s) = q(v, −w, T) + Σ w·e − Σ w·e; bill on R(s) = q_R(s)(v, t, T) + Σ(t + w)e − wΣe, constant in κ | true | none |
| 4.9 Checks | start({r}), e(r) = log 2, w = 10 | bill of 0 = −6.931472 → −∞; value of exact(0) + exact(1) is e(r) > 0, so no bid of 0 | true | none |
| 4.10(b) savings (headline) | 0 ≤ a ≤ a + t | gap((a + t)∗A) ≥ (a + t)p − q(v, a∗A) − t·p = gap(a∗A); gap(0∗A) = 0; bound b − earned(v) from (a) | nonnegative, nondecreasing, bounded | none |
| 4.10(c), (d) | library Step.lean (bill_step, Ready.after, Bid.peel, may_after, Ready.publish) | bill_step at cons(s, κ) = bill_τ(s∗A + T, κ) − s·charge + bonus; publish takes readiness, a read ≤ A and 0 < d; peel and may_after take no readiness | README = library | none |
| 4.10 Check 1 | start(s), (roots(s, 1), 0) | charge Σe; gap t·Σe − t·Σe = 0; bill after the step → tΣe − tΣe = 0 | 0 becomes a foot | none |
| 4.11(a)–(c) (headline) | library Entropy.lean (H_at, H_nn, H_mono, H_frame, H_pair, H_zero, H_pi) | p(A@0 + exact(d, f)) = d·H for 0 ≤ d; H ≥ 0; monotone under functions; pair subadditive | README = library | none |
| 4.11 Check | rates log 2, log 3 | H(sym_r) = q_R(cold, t, exact(0, sym_r)) + e(r) = e(r); tuple log 6 = 1.791759 = 0.693147 + 1.098612 | equality in subadditivity | none |
| 4.15(a) padding | cons(d, κ) | frozen = d∗0 + frozen_τ(κ); w, z those of τ at κ; fee d·0 + fee_τ(κ); {P∘rest} ∈ fast(n + 1) iff {P} ∈ fast(n) since atTop on ℝ is proper | true | none |
| 4.15(b) and Check | τ = start({r}), σ = start({r′}), c = d = {r, r′}, w = 1, e = log 2, e′ = log 3 | with the hypothesis: inc splits by 2.5(a), fees split, credits add; without it: left −1.098612, right −0.405465 | hypothesis needed and present | none |
| 4.15(c)–(e) (headline clause) | feet A + B, C + D | order(A + C, B + D) = order(A, B) + order(C, D); gaps add at every s, so savings add; H_⊕(A + C, f) = p_τ(A@0 + exact(1, f)) + p_σ(C@0) = H_τ(A, f) + 0 | true | none |
| 4.15(f) | σ = pad^m(start(s)) | rows (A_j + 0, fee_j + 0); step_σ(0, C) has charge p(C@0) = 0 and saving 0, so it is pad^(m+1)(start(s)) | 4.10(e) is a case | none |
| 5.12(a) and Check | π = (0 1), ρ = (1 2), ω(c, i) = i | act_(πρ)ω(c, 1) = ω(π(2)) = 2 = act_ρ(act_π ω)(c, 1); act_π(act_ρ ω)(c, 1) = ω(ρ(0)) = 0 | right action; library act_mul | none |
| 5.12(d) | library Seat.lean (exists_map_avoiding, Batch.exists_fresh, exists_perm) | I finite; x, y injective, off s, colours equal; indices beyond max index of s | README = library | none |
| 5.13(a), (b) (headline clause) | library Roster.lean (start_price, starts_zero, H_start) | value Q_c(v, D·s, D∗T)/Z + Σ s_i·rate; H = Q_c(cold, 0, exact(D, f))/Z = D·ent_c(f)/Z | README = library | none |
| 5.14 | eleven items against OAI26TSF pp. 193–198 | each item read at its definition (line numbers below) | the comparison is accurate | none |

## Sources: the sample

All fifteen sampled targets were checked.

- OAI26lib. For each of the 14 Locators lines I resolved every named declaration in the cached text of its file at commit 25d68c0: about 450 names over LX (Env, Split, Canvas, Support, Mix, Stitch, Stamp, Price, Raw, Join, Rename, Neutral, Fast, Prefix, Limit, Tap, Bid, Knowledge, Declare, Enlarge, Start, Gain, Step, Entropy, Shuffle, RenameChart, Seat, Roster, Deploy), DT (Kit, Lab, Mount, Run, Roll, Current, Clock) and FL/Motion; none is missing. I read in full the definitions in Env.lean, Support.lean and Price.lean and the statements listed in the table above.
- OAI26TSF. Section 8.4 begins on the page headed 193 (OAI26TSF line 9597); Definitions 8.30, 8.31 and Example 8.32 are on p. 194 (lines 9642, 9646, 9656); Definitions 8.33–8.37 and Example 8.38 on p. 195 (lines 9669–9718); Definition 8.39, Theorem 8.40 and "Realization" on p. 196 (lines 9730, 9738, 9769); the proof of Theorem 8.40 starts on p. 197 (line 9795); Proposition 8.43 is on p. 203 (line 10117) and Assumption 8.62 on p. 222 (line 11094). Page numbers were read from the running heads. The secant bound and the rewriting of the local value that item 6 of 5.14 mentions are in the proof at lines 9869–9877.
- No locator was flagged by the author as unverified.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, open head | yes | scenes |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.3 | yes, open head | yes | costs over (S, K), flavours, fees |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head | yes | kits, stations, ready reels |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | yes | yes | Can, ≤, determination |
| 1.2 | PressureLawsAndTaggedPackets §1.7 | yes | yes | contexts, ent_c, e of a desk |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | API "the desk of a ready reel": entropy e(x), ent of f equal to H(f) |
| 2.3 | PressureLawsAndTaggedPackets §1.6 | yes | yes | tests, shifts, retiming |
| 2.3 | PressureLawsAndTaggedPackets §1.7 | yes | yes | Q_c, reveals |
| 2.3 | PressureLawsAndTaggedPackets §1.8 | yes | yes | mono in the form t ≤ u + reveals(s) |
| 2.3 | PressureLawsAndTaggedPackets §2.2 | yes | yes | the last two clauses of Probing are the cold limit and the cold scaling, in that order |
| 2.3 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | configurations, record, Mix_t, scale |
| 2.3 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | costs, fees |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (a) t ≤ reveals(s) gives 0 (used in the Check) |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | lab law convex on Mix_s of configurations and tapes; rolls: cold price under 0 is 0; setup of a kit |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | (a) flow laws for every kit; (b) Probing only with an estate |
| 2.4 | PressureLawsAndTaggedPackets §1.8 | yes | yes | empty, mono, prod, reindex, ready |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (d), third clause |
| 3.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | clocks, cons, rest, slow, horizon with tick(h) = h |
| 3.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (d), second clause |
| 4.10 | PressureLawsAndTaggedPacketsPartII §1.1 | yes | yes | sites, core(r) = (r, 0) |
| 4.10 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | record(p, f), goodness |
| 4.10 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | fees over the sensors of a configuration |
| 4.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (c) shift invariance |
| 4.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | prices of a reel at a flavour; products of ready reels are ready |
| 5.12 | PressureLawsAndTaggedPackets §1.8 | yes | yes | reindex |
| 5.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | stations, ready reels, heights |
| 5.13 | PressureLawsAndTaggedPackets §1.7 | yes | yes | ent_c, reveals_c |
| 5.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (a) |
| 5.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | the setup of a kit, rig of a context |

The three suppliers are open pull requests that add new roadmap folders, each earlier in the merge order. Citations outside `*Needs:*` lines, also resolved: ConvexAnalysisAndDuality §2.4 (recession functions, on main; comparison only), EntropyAndSourceCoding §1.1 (on main; comparison only), PressureLawsAndTaggedPackets §§1.10 and 2.1, PressureLawsAndTaggedPacketsPartII §1.13, ArithmeticTensorProductFormulaPartX §2.5 (which recalls that §1.13(e)). The consumer notes agree with the consumers' heads where I read them (ActivationOfProjectedProductsPartV lists §§1.1, 1.2, 2.3(d), 2.4, 3.6–3.8, 4.9–4.11, 5.12, 5.13(d); SimultaneousFeasibilityOfPricesPartIII names §4.15 as the owner of disjoint sums; ActivationOfProjectedProductsPartIII cites no section).

Dependency check:

    depcheck: 126 roadmaps, 601 edges, 0 problem(s)

Section check (pull-request numbers and hashes left out):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIV
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or `moved:` line. `additions.json` is empty and the README has no gap and no "must provide" line.

## Duplication audit

Mathlib and Tau Ceti at the pins have none of the carriers (no scene, reel, station, lab, kit, test or trace in this sense; the only `Flow` structures are a network flow in Tau Ceti and a dynamical flow in Mathlib). The Mathlib declarations the README names exist at the pin with the stated hypotheses: `Filter.limUnder`, `Filter.bind`, `tendsto_atTop_ciSup` (Mathlib/Topology/Order/MonotoneConvergence.lean), `ConvexOn.continuousOn` (Mathlib/Analysis/Convex/Continuous.lean; it asks a finite-dimensional space, which ℝ is), `ConvexOn.slope_mono_adjacent` (Mathlib/Analysis/Convex/Slope.lean), `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean, `[Finite α]`); I elaborated a `#check` of each of these six and opened `Filter.atTop`, `Filter.map`, `Filter.Eventually` and `Filter.Tendsto` in Mathlib/Order/Filter at the pin.

A search of the open roadmaps and of main for the extended increment, entropy at a foot, mixing convexity and disjoint sums of traces finds only consumers that cite this roadmap. One object is stated twice: the stitching of tests. SimultaneousFeasibilityOfPricesPartII (open pull request) states it as its §0.21 with closure laws (a)–(f), saying it belongs in SimultaneousFeasibilityOfPrices, Layer 1, and the board design of SimultaneousFeasibilityOfPrices states it as §1.21 and calls itself the owner. Both stand after this roadmap in the merge order, and SimultaneousFeasibilityOfPricesPartIII and PartIV already cite ActivationOfProjectedProducts §2.3(d). By the rule of one owner earlier in the order, the owner is this roadmap and the change is theirs (cite §2.3(d), keeping only what goes beyond it, such as Y with probe reads); nothing in this package is to change, so I raise no remark against it and report the fact to the human reviewers.

Overlap check: read ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartIV, SimultaneousFeasibilityOfPricesPartIII, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIV (the closest open roadmaps; none listed on main or by results); nothing shared with these five (each cites this roadmap for the letter supply; cold scaling and cold limit for every kit are owned here, PressureLawsAndTaggedPacketsPartIV §2.3(b) having Probing only with an estate); the stitching of tests, shared with SimultaneousFeasibilityOfPricesPartII §0.21, is owned by ActivationOfProjectedProducts §2.3(d).

## Headline theorems, `Suggested.lean` and padding

Headlines of the Summary: neutrality (2.5(b)); convergence (3.7(b)); savings and steps (4.10(b), (d)); entropy at a foot (4.11(a)–(c), 4.15(e), 5.13(b)). Each is stated in its section with the same hypotheses. None is statable at the pins: each speaks of prices of a kit, and kits, labs, reels and costs over a scene are heavy definitions that neither pinned library has and no roadmap on main declares (the one `Kit` structure in open roadmaps is an unrelated object of NoPatchRuleByDiagonalization). The module docstring names all four and the further deep results with the carriers each lacks, and states nothing in their place. `lake env lean` on the file, run from the content checkout: exit 0, no message, no `sorry` warning (there is no declaration). There is no sorried theorem to probe, so no padding; no `set_option`, no sorry'd data, imports are two existing Mathlib modules. The README attributes no backticked name to this roadmap.

## Copyright, licences and scope

Source independence: 12 passages compared with 2 sources (items 2, 3, 5, 6, 9 and 11 of 5.14 and the locator sentence of 4.15 with OAI26TSF Definitions 8.30–8.37, Theorem 8.40(3) and p. 193; 1.2(b), 3.6(a), 3.7, 3.8 and 4.10 with the docstrings of OAI26lib LX/Support.lean and LX/Price.lean), none shared beyond two- or three-word runs the mathematics forces; largest share OAI26lib, 96 of 103 locators; contents compared with OAI26lib (a set of files with no table of contents; each section groups two to six files in the order the needs lines 1.1 → 1.2 → 2.3 → 2.4 → 2.5 → 3.6 → 3.7 → 3.8 → 4.9 → 4.10 → 4.11 force) and with OAI26TSF Section 8.4 (one unsubdivided section): independent.

Research link: the letter supply is the calculus of successive tests of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, Section 8.4 and Theorem 8.40, as that collection's Lean library formalises it; the activation inequality read in it serves the collection's results on zeros and ranks of elliptic curves and on Ш. Rests on the README's Summary and on OAI26TSF, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib and OAI26TSF (openai/math, unrefereed; venue read from the manifest and the texts at the commit named). Field: mathematics (number theory). No source author matches the roadmap's author.

## Verified sound

- Principles: every statement is for an arbitrary environment (any number field, costs, kit, D, Z > 0); no restriction on primes; nothing re-planned; suppliers earlier in the order; no algorithm; no copied passage.
- 15 of 15 sampled targets checked against the sources; 14 Locators lines resolved name by name; 29 supplier citations resolved at the heads; the Mathlib names opened or elaborated at the pin; 23 Checks recomputed, all true and each tests something (one pointer inside a Check is C01).
- Section 4.15, which has no library counterpart, was derived clause by clause from 1.2(i), 2.5(a), 3.6, 3.7(a), (c), 4.9(a), 4.10(b), (d) and 4.11(a) (rows above); its `*Needs:*` line lists what the derivation uses.
- Every `*Needs:*` line holds prerequisites only, with full roadmap names and signs; every layer has Examples and Dependencies; statuses T1 and T2 are defined in the Conventions; no process words, pull-request numbers, machine paths or source line numbers in the README, the Lean file or the manifest; `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Downstream use: entropy at a foot H_τ(A, f) as ActivationOfProjectedProductsPartII reads it, 7 clauses: environment → 1.1(a) with Mathlib `NumberField`, PressureLawsAndTaggedPackets §1.1, PressureLawsAndTaggedPacketsPartII §1.3, PressureLawsAndTaggedPacketsPartIV §2.2; Ω and signals → 1.1(c); trace → 3.6(b); cold test value p_τ → 3.7, a limit by 3.7(b); foot → 3.7; live at A → 3.8; H and the fact that A@0 + exact(1, f) is a foot → 4.11(a).
- Downstream use: a step on a ready pair as SimultaneousFeasibilityOfPricesPartIII and PartIV use it, 6 clauses: trace → 3.6(b); foot A + B → 3.7; order(A, B) a foot → 4.10(d); charge p_τ(order) → 3.7(b); saving as a limit that exists → 4.10(b); the step and B a foot of it → 4.10, 4.10(d).
- Downstream use: the roster identity H_start(roots x)(exact(0, vec_x), f∘vec_x) = ent_c(f)·D/Z as ActivationOfProjectedProductsPartV and the SimultaneousArithmeticRealization parts use it, 6 clauses: context c of the kit's flow → PressureLawsAndTaggedPackets §1.7 and PressureLawsAndTaggedPacketsPartIV §2.2; roster, with existence off any finite set of roots → 5.12(c), (d); vec_x → 5.13; start trace → 3.6(b); foot exact(0, vec_x) → 5.13(b); ent_c and the units → PressureLawsAndTaggedPackets §1.7 and 1.1(a).
- In Lean none of the three is statable (carriers absent at the pins, as the docstring says); no statement of them could be written against a pinned carrier.
- Filed text: 14 sections compared; departures: none. Filed §10(d) (board issue 41530) is carried as corrected: F02 of the first review of the design (readiness added to the publication clause); I checked it against that finding: the library's Ready.publish takes readiness, and the README's Check "Publication needs readiness" gives the refuting instance. The identity of slopes of filed §2(a) is carried as a citation of PressureLawsAndTaggedPacketsPartIV §2.2, which states both of its clauses; the filed citations follow the suppliers to the ids they have now (Part I §§1(a), 2, 5(a) → §§1.1, 1.6–1.8, 2.2; Part II §§2–3 → §§1.1–1.3; Part IV §§1, 2, 3(a) → §§1.1, 2.2, 2.3(a)); statuses are as filed; the filed end goal opens the Summary in the README's words. Beyond the filed text: section 4.15, the Checks other than the two filed, the numbering table and the consumer list; all reviewed above.

## Not verifiable

- The T2 clauses (2.3(a), (c), 4.10(a), 5.12(c), the identity of rig prices of 5.13) rest on the library's proofs in DT. I confirmed that the named declarations exist and read the statements of Q_mix, limit_widen, Chart.up, Chart.bounded and Roster.chart_q; I did not build the library or follow its proofs, and the README claims no more than that.
- Whether Proposition 8.43 and Assumption 8.62 of OAI26TSF are the counterparts of the activation inequality as ActivationOfProjectedProductsPartII states it: that roadmap is a board design, not read here; both statements are lower bounds for an activation, at the pages cited.

## Source issues

- none

## For the human reviewers

- The headline clause on disjoint sums of traces (4.15) is not in the Lean development: OAI26TSF Theorem 8.40(3) states the simultaneous form, the library has the start-trace case only, and the README derives it by a written route, checked above.
- The stitching of tests is stated here (2.3(d)), in SimultaneousFeasibilityOfPricesPartII §0.21 (open pull request) and in the board design of SimultaneousFeasibilityOfPrices §1.21, which calls itself the owner; this roadmap is earlier in the merge order.
- Both sources are machine-written and unrefereed (openai/math, Apache-2.0 per the manifest's version note); `Suggested.lean` declares nothing, so no declaration repeats a name of that library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3468cce8bf0f49452b3f9f0137d38c07fc9eb4f0", "job": "REV-PKG-ActivationOfProjectedProducts", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-p2"} -->
