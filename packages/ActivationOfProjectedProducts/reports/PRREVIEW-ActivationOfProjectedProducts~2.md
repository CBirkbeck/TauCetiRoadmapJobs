# Review of ActivationOfProjectedProducts (pull request #9034 at ecc04ee)
**Verdict:** accepted

**Summary.** Possibly out of scope: the disjoint-sum clause 4.15(e) of a headline has neither a formal nor a refereed source; decision 1 covers everything else. Accepted: this head repairs both findings and all three small corrections of the first review, and I found no new finding. Every statement I recomputed agrees with the library's declarations, the suppliers at their heads and the roadmap's own Checks, including section 4.15, which the roadmap proves itself and which I derived again clause by clause. There is one format note and no small correction. The human reviewers have the scope of 4.15 and the licence of the machine-written sources to decide.

## N01 — The overview runs to about 600 words, against the guide of about 500 for a long roadmap; shortening it is optional.

## Earlier findings

- R01 (stitched tests narrower than the library, restated by two later roadmaps): repaired. 2.3(d) now reads "Let Ω be any type and P, P′ any ports. For a test X on Ω at P and a test Y on Ω at P′ …", which is the generality of `Stitch` in OAI26lib LX/Stitch.lean (first test at ports P, second at ports Q, result at P); the stitch inequality keeps its case "For Ω = c.Ω, a test X at v and an exact test Y". The scope paragraph and the Boundaries sentence say the same.
- R02 (the overview's definition of a sound chart): repaired. The overview now says "*sound* when its declarations are legal and their arguments use the chart", as 1.2(c) does.
- C01 (direction of the activation inequality): repaired in the overview and in the description ("a lower bound on the entropy at a foot of sums of sector projections …").
- C02 (Part IV as a reader): repaired. The overview names Parts II and V only, and the consumer line for Part IV ends "it uses no section of this roadmap".
- C03 (three sentences of the description): repaired, all three.
- N01 (length of the overview): unchanged, and still optional; repeated above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(i)–(iii) and Checks | constant f; c = ∅; x, y agreeing on u ∩ v | constant f uses ∅ and is the constant name at every level; glued point agrees with x on u, y on v | true; "same level" needed | none |
| 1.2(i)–(iii) and Checks | {a}, a legal; ∅; illegal a, #Pad ≥ 2 | arg_a uses only lower spots, so ∅, so constant: {a} not sound; charts within ∅ = {∅}; pad_a supported nowhere | true; matches Chart.Sound | none |
| 2.3(a)–(c), first Check | f at cold, starts 0; w = 0 | d ≤ 0: read below reveals(0), cost 0; d ≥ 0: d·ent; w = 0: 0 = 0·Q | max(d, 0)·ent convex; matches Q_mix, cold_scale | none |
| 2.3(d) definition and laws | X at ports P, Y at ports P′; a, b of any sign | library: Stitch A B with A at P, B at Q, result at P; Stitch.dil needs a ≥ 0, stitch_dil none | equal generality | none |
| 2.3(d) stitch inequality, second Check | d = 1.5, e = 2, w = 4, p = 3/4 | (3/4)(1.5/0.75) + (1/4)(4·2) = 3.5 = d + e; both sides (d + e)·ent | sharp; matches Q_stitch | none |
| 2.4(e)–(g) and Checks | one desk of slope log 2, D = 2, Z = 4; u = 1, d = 0 | q = 2·log 2/4 = 0.346574, variant Z/D gives 1.386294; (g) without u ≤ d: −0.693147 against 0 | true | none |
| 2.4(f) | u < d ≤ z, φ convex | φ(u) ≤ q(T); slope on [u, d] ≥ r, so φ(z) ≥ q(T) + (z − u)r; (e) gives ≤ | equality | none |
| 2.5(b) Neutrality (headline) | ∅ ⊆ {r}, T = 0, w = 1, e(r) = log 2; one declaration a | inc_{r} = 0.693147 − 0.693147 = 0 = inc_∅; declaration: q_c(T) + (z + 2w)e(a) − tax_a = q_c(T) | true; matches inc_sub | none |
| 3.6(a), (i)–(v) and Check | fast(2); far(τ) | {κ(0) ≤ κ(1)} eventual, reverse not; fee = w·Σe + Σκ(j)·fee_j as feesAt; horizon = tick(horizon) ≤ fast(n + 1) | true | none |
| 3.7(b) Convergence (headline) | start({r}), T = exact(0, sym_r), c = {r}, e = log 2 | w ≥ 0: bill 2w·e − w·e − w·e = 0; w = −1: bill 0 + e + e = 1.386294 ≥ 0 = q | q ≤ bill everywhere; matches converge_bill | none |
| 3.7(c), (d) | foot X; r = 0 | solid(X) = X, so the two limits of validity are the foot's; p(0∗X) = 0 | true | none |
| 3.8(a), (d), (f); 4.9 second Check | start({r}), exact(0, sym_r), exact(1, sym_r) | fee 0 would bid 0 for a test of value e(r) > 0; Lipschitz fee (1 − 0)·e(r) is consistent | true | none |
| 4.9(b), (d), first Check | start(s), Σe = log 2, w = 10 | inc_R(s) = q(−w, T) + wΣe − wΣe; bill of 0 is −6.931472 → −∞ | 0 no foot; roots(s, 0) a foot | none |
| 4.10(b) Savings (headline), (c), (d) | start(s), A = roots(s, 1); illegal a | gap(t∗A) = tΣe − tΣe = 0; step fee adds s·charge; A not based on ∅ so not ready | true; matches gap_grows, gap_bounded, Ready.publish | none |
| 4.11 Entropy at a foot (headline) | start(s), rates log 2 and log 3 | H(sym_r) = e(r); tuple 0.693147 + 1.098612 = 1.791759 | subadditivity sharp; matches H_at, H_frame | none |
| 4.15(a) | cons(d, κ) | frozen = frozen_τ(κ) + d∗0, fee = fee_τ(κ) + d·0, w, z unchanged; {P∘rest} ∈ fast(n + 1) iff {P} ∈ fast(n) | bills equal | none |
| 4.15(b) and second Check | start({r}), start({r′}), c = d = {r, r′}, w = 1, log 2, log 3 | left −w·e(r′) = −1.098612; right w·e(r) − w·e(r′) = −0.405465 | hypothesis on roots needed and present | none |
| 4.15(c)–(e) (headline clause) | m = 0; feet A, C; f live at A | start(s₁) ⊕ start(s₂) = start(s₁ ∪ s₂); H(A + C, f) = p_τ(A@0 + exact(1, f)) + p_σ(C@0) = H_τ(A, f) + 0 | true | none |
| 4.15(d), (f) | σ = pad^m(start(s)), pair (0, C) | charge p_σ(C@0) = 0, gap(s∗C@0) = 0, step = pad^(m+1)(start(s)); rows (A_j + 0, fee_j + 0) | 4.10(e) recovered | none |
| 5.12(a), (d) and Check | π = (0 1), ρ = (1 2), ω(c, i) = i | act_(πρ)ω(c, 1) = 2 = act_ρ(act_π ω)(c, 1); other order gives 0 | right action | none |
| 5.13(b) Roster entropy (headline) | one desk, f = id, D = 2, Z = 4, slope log 2 | Q(cold, 0, exact(D, id))/Z = D·ent/Z = 0.346574 = rate(d) | agrees with 2.4, 4.11; matches H_start | none |
| 5.14 | items 3, 7, 8, 9, 11 | Definition 8.33 (2SC subtracted), Theorem 8.40(1)–(3), ultrafilters on p. 193 as described | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | scenes |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | costs over (S, K), flavours, fees |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | ready reels, stations, kits |
| 1.2 | PressureLawsAndTaggedPackets §§1.6 and 1.7 | yes | yes | Can and ≤; flows, Q_c, ent_c, reveals, e |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | the desk of a ready reel: entropy e(x), ent of f is H(f) |
| 2.3 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8 and 2.2 | yes | yes | law mono; the last two clauses of Probing |
| 2.3 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3 | yes | yes | configurations, Mix_t; costs |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3 | yes | yes | (a) of §1.1; lab law convex, the lab's price, cold price of a roll under 0; §2.3(a) for every kit |
| 2.4 | PressureLawsAndTaggedPackets §1.8 | yes | yes | empty, mono, prod, reindex, ready |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (a); (d), third clause, with x = D(d − u) |
| 3.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | clocks, cons, the horizon with tick(h) = h |
| 3.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (d), second clause |
| 4.10 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes | core, records, goodness, fees |
| 4.10 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2 | yes | yes | (c) shift invariance; prices of rolls |
| 5.12 | PressureLawsAndTaggedPackets §1.8 | yes | yes | reindex |
| 5.12 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes | record(core(h), port), matching |
| 5.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | reels, ready reels, labs, matching |
| 5.13 | PressureLawsAndTaggedPackets §1.7 | yes | yes | reveals, ent_c |
| 5.13 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2 | yes | yes | (a) mono; the setup of a kit |

- Filed text: 14 sections compared (with the scope, status, ownership and "Why it matters" paragraphs of board issue 41530); departures: none. §3(d) is carried with its definition at any ports, as the first review's R01 asked, and the filed stitch inequality (X at v, Y exact) stays as stated; §10(d) is carried as corrected: F02 (the library's Ready.publish takes readiness). Section 4.15 is beyond the filed text.
- Source locators checked against the text: OAI26TSF Section 8.4 (p. 193), Definitions 8.30–8.31, Example 8.32 (p. 194), Definitions 8.33–8.37, Example 8.38 (p. 195), Definition 8.39, Theorem 8.40, Realization (p. 196), the proof (p. 197), Proposition 8.43 (p. 203), Assumption 8.62 (p. 222); printed page numbers read from the running heads. All 450 declaration names of the 13 Locators lines were found in the named OAI26lib files at commit 25d68c0.
- Library statements opened and compared with the README: Stitch and its laws (LX/Stitch.lean, LX/Stamp.lean), Mix, Q_mix, continuous_dil, Q_stitch (LX/Mix.lean), cold_scale, cold_limit (DT/Current.lean), Key.Legal, Chart.Sound, charts, On (LX/Support.lean), every definition of LX/Price.lean, inc_sub, union_inc, converge_bill, Holds.limit_iff, gap_grows, gap_bounded, gain_limit, bounded, Ready.after, Ready.publish, Bid.peel, Ready.step_enlarge, H_at, H_frame, H_left, H_right, chart_q, H_start, Lab.pay, Run.
- Pinned Mathlib: `ConvexOn.continuousOn` (Mathlib/Analysis/Convex/Continuous.lean), `ConvexOn.slope_mono_adjacent` (Mathlib/Analysis/Convex/Slope.lean), `tendsto_atTop_ciSup` (Mathlib/Topology/Order/MonotoneConvergence.lean), `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean, `[Finite α]` on the domain), `Filter.limUnder` (Mathlib/Topology/Defs/Filter.lean). Neither pinned library has scenes, reels, labs, kits, traces or stitched tests.
- Cross-roadmap citations resolved: the 19 Needs items above, at PressureLawsAndTaggedPackets (4300cfd), Part II (b8bf580) and Part IV (9924448); ConvexAnalysisAndDuality §2.4 and EntropyAndSourceCoding §1.1 on main; ArithmeticTensorProductFormulaPartX §2.5 and PressureLawsAndTaggedPacketsPartII §1.13 at their heads; the consumer lines against Parts II–V, the four parts of SimultaneousFeasibilityOfPrices and Parts II–IV of SimultaneousArithmeticRealization.
- Automatic checks: all passed at this head. Dependency check, run again: `depcheck: 137 roadmaps, 677 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s)` (the three suppliers read at the heads above).
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file declares nothing, so there is no `sorry` warning, nothing for the one-tactic probe and nothing for a `#check` comparison.
- The end goal: OAI26lib EllipticRank/Ambient/Host.lean has the activation inequality (Apex.Spirit) as a field `spirit` of its data, as the Summary and the filed text say.

Downstream use: the activation inequality as ActivationOfProjectedProductsPartII states it (OAI26lib Apex/Spirit.lean, Spirit), 6 clauses: the environment of the studio → 1.1(a); trace τ → 3.6(b); foot G → 3.7; f, g live at G → 3.8; entropy at a foot of the output and of (f, g) → 4.11; typed signals, problems, readiness and caps → ActivationOfProjectedProductsPartII.
Downstream use: stitched tests at other ports (SimultaneousFeasibilityOfPrices §1.21, SimultaneousFeasibilityOfPricesPartII §0.21), 3 clauses: X at any ports P → 2.3(d); Y at any ports P′ → 2.3(d); closure laws → 2.3(d).
Downstream use: rosters in SimultaneousArithmeticRealizationPartIII, 4 clauses: roster of a context → 5.13; foot exact(d, vec_x) → 5.13(b); entropy of f∘vec_x equal to ent_c(f)·D/Z → 5.13(b); seats and fresh batches → 5.12(c), (d). None of the three is statable at the pins (no kits), as the docstring of `Suggested.lean` says.

Overlap check: read ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealizationPartIII, PressureLawsAndTaggedPacketsPartIV, SimultaneousFeasibilityOfPricesPartIII and ActivationOfProjectedProductsPartV, and also SimultaneousFeasibilityOfPrices and its Part II. Stitched tests: owner this roadmap (2.3(d)), now at the generality the two SimultaneousFeasibilityOfPrices roadmaps need; their §1.21 and §0.21 still state the definition and describe 2.3(d) as it was, which is for those pull requests to update. Kits, labs and reels: owner PressureLawsAndTaggedPacketsPartIV, cited here. Charts, traces, feet, entropy at a foot, seats and rosters: owner here, cited by the later roadmaps. Nothing else shared.

Source independence: 12 passages compared with 2 sources: items 3, 7, 8, 9 and 11 of 5.14 and the locator sentence of 4.15 against OAI26TSF Definition 8.33, Theorem 8.40(1)–(3) and p. 193; the definitions of 1.2(b), 1.2(c), 2.3(a), 2.3(d), 3.7 and 3.8 against the docstrings and declarations of LX/Support.lean, LX/Mix.lean, LX/Stitch.lean and LX/Price.lean. Nothing shared beyond forced phrases of at most four words. Largest share OAI26lib, 13 of the 15 Locators lines. Contents compared with the list of LX files (no table of contents) and OAI26TSF Section 8.4: independent; the order is forced by the Needs lines (2.5 on 2.4 on 2.3; 3.7 on 3.6; 3.8 on 3.7; 4.10 on 4.9; 5.13 on 4.11 and 5.12).

Research link: the letter supply is the calculus of successive tests of OpenAI (2026), OAI26TSF Section 8.4 (Definitions 8.30–8.39, Theorem 8.40); that collection states its activation inequality in this calculus (Definition 8.41, Proposition 8.43) and uses it toward finiteness of Tate–Shafarevich groups. Rests on the README's Summary and on OAI26TSF and OAI26lib, read.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for section 4.15 alone: padding and disjoint sums of traces, with the headline clause 4.15(e), are proved by the roadmap ("written here"). The 47 files of the openai/math Lean development under EllipticRank/LEX at 25d68c0 define no sum of two traces; the only source is OAI26TSF Theorem 8.40(3), an unrefereed OpenAI Math Release preprint (2026), so maintainers' decision 1 ("Roadmaps whose headline targets…") does not reach it. That Lean development carries every other headline and notion. Field: number theory. No author name matches.

## Not verifiable

- The T2 routes of 2.3(a), (c), 4.10(a), 5.12(c) and 5.13 beyond the named declarations (the internals of blends, meters, mounts and runs) were not followed step by step; the end statements were compared with the library's.

## Source issues

- none

## For the human reviewers

- Scope: 4.15 (README lines 453–488) defines padding and disjoint sums of traces and proves (a)–(f) by a written route. The Lean development at 25d68c0 has no sum of two traces, the fourth headline includes 4.15(e), and the only source is OAI26TSF Theorem 8.40(3).
- Licence: OAI26TSF and OAI26lib come from openai/math under Apache-2.0, with the appendix's copyright placeholder unfilled (filed text, licence field), and both are machine-written. `Suggested.lean` declares nothing, so no declaration repeats a name of that library.
