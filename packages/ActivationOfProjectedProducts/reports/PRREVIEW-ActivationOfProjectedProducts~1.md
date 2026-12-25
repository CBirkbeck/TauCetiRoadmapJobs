# Review of ActivationOfProjectedProducts (pull request #9034 at e040032)
**Verdict:** needs changes

**Summary.** Possibly out of scope: the disjoint-sum clause 4.15(e) of a headline has neither a formal nor a refereed source; decision 1 covers everything else. Changes are needed for two findings. First, the stitching of tests has no single owner: 2.3(d) defines it more narrowly than the library it restates, and two later roadmaps restate the general definition and say it belongs here. Second, the overview defines a sound chart without the closure condition, which contradicts 1.2. Every other statement I tested agrees with the library's declarations, the suppliers and its own Checks. There are three small corrections (the direction of the activation inequality as the overview and the description put it, Part IV listed as a reader of this calculus, and three sentences of the description) and one format note. The human reviewers have the scope of 4.15 and the licence of the machine-written sources to decide.

## R01 (P2) — Stitched tests have no single owner: 2.3(d) defines them more narrowly than its source, and two later roadmaps restate the general definition and hand it back here

SimultaneousFeasibilityOfPrices and its Part II need stitching for tests at their own ports, and 2.3(d) does not cover those. So each restates the definition with its closure laws, the object ends up stated three times, and SimultaneousFeasibilityOfPricesPartIII cites stitching from two owners (its README lines 633 and 634, head cd8f9a2).

How I know: 2.3(d), line 137, defines stitching only "For a test X at v on Ω and an exact test Y on Ω", with v a mode of this environment. So X carries the ports of the kit's setup and Y has exact reads only. The library's `Stitch` (OAI26lib LX/Stitch.lean) takes its first test at any ports P and its second at any ports Q, and `Stitch.up`, `Stitch.pull`, `Stitch.shift` and `Stitch.sum` are proved at that generality. SimultaneousFeasibilityOfPrices §1.21 (its README lines 116–118, head a3ca37f) states the definition for X at ports P and Y at ports Q, and says that the section "belongs in ActivationOfProjectedProducts Layer 2". SimultaneousFeasibilityOfPricesPartII §0.21 (line 78, head 2c424ca) states it a third time. The Boundaries sentence here (line 629) expects later roadmaps to cite 2.3(d), "stating only what they add". The restriction to ports of a mode prevents that, and this roadmap is the earlier one in the merge order.

Smallest change: in 2.3(d), define stitched tests and state their closure laws for X a test on Ω at any ports and Y a test on Ω at any ports, as LX/Stitch.lean does. Then state the stitch inequality for Ω = c.Ω with X a test at v and Y exact, which is the present form and stays as that case. The two later roadmaps can then cite 2.3(d).

## R02 (P2) — The overview's definition of a sound chart drops the condition that each declaration's argument uses the chart, which contradicts 1.2

A reader who starts from the overview takes {a}, for a legal declaration a, to be a sound chart. That reader then finds 1.2(i), "a nonempty sound chart contains a root", false. Line 5 says that a chart is "*sound* when its declarations are legal". But 1.2(c) (line 88) also asks that each declaration have its "argument using the chart", and the first Check of 1.2 shows that {a} is never sound: arg_a uses only spots of lower level. The library's `Chart.Sound` (LX/Support.lean) has both conditions. The fix is to say "sound when its declarations are legal and their arguments use the chart".

## C01 — The activation inequality is described with its direction reversed

Line 3 calls it "a lower bound by entropy at a foot for sums of sector projections of products of signals". The description's summary block goes further and says that such sums "are bounded below by entropy at a foot". The inequality in fact bounds the entropy from below. OAI26TSF Definition 8.41 (p. 203) defines the activation as the entropy of the output tuple, and Proposition 8.43 bounds it from below. The library's `Spirit` (Apex/Spirit.lean) bounds `τ.H G (output A f g)` from below. ActivationOfProjectedProductsPartII's Summary says "a lower bound on the entropy of sums". Both places would read "a lower bound on the entropy at a foot of sums of sector projections of products of signals valued in ℤ/2^k and ℤ/2".

## C02 — ActivationOfProjectedProductsPartIV, at its head, reads nothing in this roadmap

The overview says that Parts IV and V read their signals in the same calculus (line 3). It also lists Part IV among the roadmaps that "read their traces, feet and entropies in the letter supply" (line 13). The consumer line (597) says that it "names objects with 1.1(c) and 1.2(a)". At its head (3b3c639), Part IV says that it uses ActivationOfProjectedProductsPartII §4.14 and ActivationOfProjectedProductsPartIII §§2.18, 3.15 and 3.16 (its line 36). Its one mention of this roadmap (its line 43) says that its own spots and charts are not this roadmap's. The repair is to name Part V alone in the two overview sentences, and to say in the consumer line that Part IV uses no section of this roadmap, as that line already says of Part III.

## C03 — Three sentences of the pull request's description do not match the head

- "All of them read their signals in the calculus this roadmap builds": Part III uses no section of this roadmap (README line 596), and neither does Part IV at its head. It would read: "ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartV read their signals in the calculus this roadmap builds".
- "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti": `Suggested.lean` declares nothing. It would read: "`Suggested.lean` states no declaration, because no headline is statable at the pins, which have no scenes, costs, reels, labs or kits; its docstring names each headline and what it lacks".
- "the targeted Lake build succeeds with `sorry` as the only warning": the build gives no warning at all. It would read "succeeds with no warning".

## N01 — The overview runs to about 596 words, against the guide of about 500 for a long roadmap; shortening it is optional.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(i), (ii) and Checks | f constant; c = ∅; constant names at levels 0 and 1 | constant f uses ∅; the name of level max ∅ = 0 exists; two levels share one argument | true; "same level" is needed | none |
| 1.2(i), (ii) and Checks | {a} with a legal; s = ∅; illegal a with #Pad ≥ 2 | {a}: arg_a uses ∅, so constant, so not sound; charts within ∅ = {∅}, a proper principal filter; pad_a supported nowhere | true | none |
| Overview gloss of soundness (line 5) | {a}, a legal, arg_a = sym_r | gloss: sound; 1.2(c): not sound, since arg_a uses r ∉ {a} | the gloss is false | R02 |
| 2.3(a)–(c) and the first Check | b = 0, T = exact(1, f), cold; w = 0 | Q(cold, 0, exact(x, f)) = max(x, 0)·ent, convex; w = 0 gives 0 = 0·Q | true; matches Q_mix, cold_scale, cold_limit | none |
| 2.3(d), stitch inequality and second Check | w = 4, p = 3/4, d = 1.5, e = 2, g = 0.7, h = −1.3; one read at cold | mixture depth 3.5 = d + e, start −0.6 = g + h; both sides (d + e)·ent | true; matches Q_stitch | none |
| 2.3(d), generality | X at another roadmap's ports P, Y at ports Q | README: X at a mode v, Y exact; library Stitch: any P, Q; SimultaneousFeasibilityOfPrices §1.21 restates | narrower than its source | R01 |
| 2.4(e), (g) and Checks | one desk of slope log 2; D = 2, Z = 4; u = 1, d = 0 | q = 0.346574, the variant e·Z/D gives 1.386294; without u ≤ d: −0.693147 against the true 0 | true | none |
| 2.4(f) | D = Z = 1, slope log 2, u = 0, d = 1, z = 3, r = log 2 | φ(1) = 0.693147 meets the hypothesis 0.693147; φ(3) = 2.079442 = 3r | equality | none |
| 2.5(b) Neutrality (headline) and Check | ∅ ⊆ {r}, T = 0, w = 1, z = 5, e(r) = log 2 | inc_{r} = 0.693147 − 0.693147 = 0 = inc_∅; a tax of 2w·e would give −0.693147 | true; matches inc_sub | none |
| 3.6(a) and Check | fast(2); far(τ) with w = 3 | {κ(0) ≤ κ(1)} holds eventually, {κ(1) ≤ κ(0)} does not; every z ≥ 9 = w² qualifies | true; matches fast in Price.lean | none |
| 3.7(b) Convergence (headline) | start({r}), T = exact(0, sym_r), c = {r}, e = log 2 | bill 0 for w ≥ 0; at w = −1 bill 1.386294 ≥ 0 = q | q ≤ bill at every clock | none |
| 3.7(d) | r = 0; start(s), rates log 2 and log 3, d = 3 | p(0∗X) = 0; p(roots(s, 3)) = 5.375278 = 3·1.791759 | true | none |
| 3.8(a), (d), (f) and the second Check of 4.9 | start({r}), A = exact(1, sym_r), B = exact(0, sym_r) | appending at fee 0 would give e(r) ≤ 0, false; fee e(r) by the Lipschitz rule holds | true | none |
| 4.9(b) and first Check | start(s), Σe = log 2, w = 10 | bill of 0 is −6.931472, tending to −∞, so no foot; roots(s, 0) has value 0 | true | none |
| 4.10(b) Savings (headline) and Checks | start(s), A = roots(s, 1); illegal a on start(∅) | gap(t∗A) = tΣe − tΣe = 0, gain 0; A not based on ∅, so not ready and pad_a not live | true; library Ready.publish takes readiness | none |
| 4.11 Entropy at a foot (headline) and Check | start(s), rates log 2 and log 3 | H(sym_r) = e(r); the tuple gives 1.791759 = 0.693147 + 1.098612 | subadditivity is sharp | none |
| 4.11(c), generator clause | B a foot known from A | library H_frame: H(B, f) ≤ H(A, f), the README's direction | true as stated | none |
| 4.15(b) and second Check | start({r}), start({r′}), c = d = {r, r′}, w = 1 | left −1.098612, right −0.405465; the hypothesis on roots excludes this chart | hypothesis needed and present | none |
| 4.15(d), (f) | τ + s against τ ⊕ pad^m(start(s)); simultaneous steps | rows (A_j + 0, fee_j + 0); step of (0, C) prepends (0, 0) with gain 0; charges and gains add | equal | none |
| 5.12(a) and Check | π = (0 1), ρ = (1 2), ω(c, i) = i | act_(πρ)ω(c, 1) = 2 = act_ρ(act_π ω)(c, 1); act_π(act_ρ ω)(c, 1) = 0 | right action; matches act_mul | none |
| 5.12(d) | I = ∅; x, y avoiding s | empty batch, π = 1; library exists_map_avoiding, Batch.exists_perm | true | none |
| 5.13(b) Roster entropy (headline) and Check | one desk, f = id, D = 2, Z = 4, slope log 2 | H = ent(id)·D/Z = 0.346574 = rate | agrees with 2.4 and 4.11; matches H_start | none |
| 5.14 | items 2, 3, 6–9 and 11 | Definition 8.31(1)–(2), 8.33 (2SC subtracted), 8.37, Theorem 8.40(1)–(3), the ultrafilter on p. 193 each match | true | none |
| Overview: activation inequality | OAI26TSF Definition 8.41, Proposition 8.43; Apex/Spirit.lean | the activation (output entropy) is bounded below; the README's phrase reads as sums bounded by entropy | misleading | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | scenes |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | costs over (S, K), flavours, fees |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | reels, ready reels, stations, kits |
| 1.2 | PressureLawsAndTaggedPackets §§1.6 and 1.7 | yes | yes | reads, Can, ≤; flows, Q_c, ent_c, reveals, e |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | the desk of a ready reel: entropy e(x), ent = H(f) (identity of slopes) |
| 2.3 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8 and 2.2 | yes | yes | flow law mono; Probing's last two clauses |
| 2.3 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3 | yes | yes | configurations, Mix_t; costs |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3 | yes | yes | lab law convex; rig of a context; cold price of a roll under 0 is 0; 2.3(a), (b) |
| 2.4 | PressureLawsAndTaggedPackets §1.8 | yes | yes | empty, mono, prod, reindex, ready |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (a); (d) third clause |
| 3.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | clocks, cons, the horizon, tick |
| 3.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (d) second clause (Lipschitz) |
| 4.10 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes | core, records, goodness, fees |
| 4.10 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2 | yes | yes | (c) shift invariance; prices of rolls |
| 5.12 | PressureLawsAndTaggedPackets §1.8 | yes | yes | reindex |
| 5.12 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes | record(core(h), port) and matching in the definition of a run |
| 5.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | reels, ready reels, labs, matching |
| 5.13 | PressureLawsAndTaggedPackets §1.7 | yes | yes | reveals, ent_c |
| 5.13 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2 | yes | yes | (a) mono; the rig of a context |

- Filed text: 14 sections compared (with the scope, status, ownership and "Why it matters" paragraphs of board issue 41530); departures: none. §10(d) is carried as corrected: F02, which I checked: the library's Ready.publish takes readiness, and the second Check of 4.10 refutes the filed form. The identity of slopes of §2(a) is cited from PressureLawsAndTaggedPacketsPartIV §2.2 (the desk of a ready reel). Item 9 of §14 names the added 4.15.
- Source locators checked against the text: 13 in OAI26TSF (Section 8.4 p. 193; Definitions 8.30–8.31 and Example 8.32 p. 194; Definitions 8.33–8.37 and Example 8.38 p. 195; Definition 8.39, Theorem 8.40 and Realization p. 196; proof from p. 197; Proposition 8.43 p. 203; Assumption 8.62 p. 222). In OAI26lib, every declaration named in the 13 Locators lines (1.1–5.13) was found in the cached files at commit 25d68c0, and about 45 statements were compared with the README.
- Library declarations opened at the pin: Mathlib `ConvexOn.continuousOn` (Analysis/Convex/Continuous.lean, finite-dimensional section), `ConvexOn.slope_mono_adjacent` (Analysis/Convex/Slope.lean), `tendsto_atTop_ciSup` (Topology/Order/MonotoneConvergence.lean), `Equiv.Perm.exists_extending_pair` (Logic/Equiv/Fintype.lean, `[Finite α]`), `Filter.limUnder` (Topology/Defs/Filter.lean). Tau Ceti at the pin has no scenes, reels, labs or kits.
- Cross-roadmap citations resolved: 19 Needs items in PressureLawsAndTaggedPackets (4300cfd), Part II (b8bf580) and Part IV (9924448); ConvexAnalysisAndDuality §2.4 and EntropyAndSourceCoding §1.1 on main; ArithmeticTensorProductFormulaPartX §2.5; the consumer citations in nine open roadmaps.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 136 roadmaps, 667 edges, 0 problem(s)`. Section check: `0 finding(s)` (citations of the three suppliers read at the heads above).
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file has no declaration, so there is no `sorry` warning and nothing for a `#check` comparison.

Downstream use: the activation inequality as ActivationOfProjectedProductsPartII states it (library Apex/Spirit.lean, Spirit), 6 clauses: the environment of the studio → 1.1(a); trace τ → 3.6(b); foot G → 3.7; f, g live at G → 3.8; entropy at a foot of the output and of (f, g) → 4.11; typed signals, problems, readiness and caps → ActivationOfProjectedProductsPartII.
Downstream use: stitched tests in SimultaneousFeasibilityOfPrices §1.21 and SimultaneousFeasibilityOfPricesPartII §0.21, 3 clauses: X at any ports P → no provider here (2.3(d) has X at a mode's ports), R01; Y at any ports Q → no provider here (2.3(d) has Y exact), R01; closure laws → 2.3(d) at its generality.
Downstream use: rosters in SimultaneousArithmeticRealizationPartIII, 4 clauses: roster of a context → 5.13; foot exact(d, vec_x) → 5.13(b); entropy of f∘vec_x equal to ent_c(f)·D/Z → 5.13(b); seats and fresh batches → 5.12(c), (d). None of the three is statable at the pins (no kits), as the docstring of `Suggested.lean` says.

Overlap check: read ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealizationPartIII, PressureLawsAndTaggedPacketsPartIV, SimultaneousFeasibilityOfPricesPartIII and ActivationOfProjectedProductsPartV, and also SimultaneousFeasibilityOfPrices. Stitched tests: owner this roadmap (2.3(d)), restated in SimultaneousFeasibilityOfPrices §1.21 and Part II §0.21 (R01). Prices of isomorphic reels: owner here (5.12(c)); ActivationOfProjectedProductsPartII uses the fact in a route, citing the library. Kits, labs and reels: owner PressureLawsAndTaggedPacketsPartIV, cited here. Charts, traces, feet, entropy at a foot, seats and rosters: owner here, cited by the four later roadmaps.

Source independence: 14 passages compared with 2 sources: items 2, 3, 5, 6, 9 and 11 of 5.14 and the locator sentence of 4.15 against OAI26TSF Definitions 8.31, 8.33, 8.36, 8.37, Theorem 8.40(3) and p. 193; the definitions in 1.2(b), 1.2(c), 3.6(a), 3.6(b), 3.8 and 4.10 against the docstrings of LX/Support.lean and LX/Price.lean. Nothing is shared beyond forced phrases of at most four words. The largest share is OAI26lib, with 13 of the 15 Locators lines. Contents were compared with the LX file list (no table of contents) and with OAI26TSF Section 8.4: independent. The order of the sections is forced by the Needs lines (2.5 on 2.4 on 2.3; 3.7 on 3.6; 3.8 on 3.7; 4.10 on 4.9; 5.13 on 4.11 and 5.12).

Research link: the letter supply is the calculus of successive tests of OpenAI (2026), OAI26TSF Section 8.4 (Definitions 8.30–8.39, Theorem 8.40). That collection states its activation inequality in this calculus (Definition 8.41, Proposition 8.43) and uses it toward finiteness of Tate–Shafarevich groups. This rests on the README's Summary and on OAI26TSF, read.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for section 4.15 alone: padding and disjoint sums of traces, with the headline clause 4.15(e), are defined and proved by the roadmap ("written here"). The openai/math Lean development at 25d68c0 has no sum of two traces, and the only source is OAI26TSF Theorem 8.40(3), an unrefereed OpenAI Math Release preprint (2026), so maintainers' decision 1 ("Roadmaps whose headline targets…") does not reach it. That Lean development carries every other headline and notion (decision 1). Field: number theory. No author name matches.

## Not verifiable

- That the collection's main assemblies of the three end results take the activation inequality as data: I opened only Apex/Spirit.lean, which states the inequality on traces, feet and H; the assemblies that use it are not in the cache.
- The T2 routes of 2.3(a), (c), 4.10(a), 5.12(c) and 5.13 beyond the named lemmas (the internals of blends, meters, mounts and runs) were not followed step by step.

## Source issues

- none

## For the human reviewers

- Scope: 4.15 (README lines 453–488) defines padding and disjoint sums of traces and proves (a)–(f) by a written route. The Lean development at 25d68c0 has no sum of two traces, the fourth headline includes 4.15(e), and the only source is OAI26TSF Theorem 8.40(3).
- Licence: OAI26TSF and OAI26lib come from openai/math under Apache-2.0, with the appendix's copyright placeholder unfilled (filed text, licence field), and both are machine-written. `Suggested.lean` declares nothing, so no declaration repeats a name of that library.
