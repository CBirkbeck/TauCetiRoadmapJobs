# Design report: DESIGN-SimultaneousFeasibilityOfPricesPartIII

Files written: `packages/SimultaneousFeasibilityOfPricesPartIII/design/README.md`, `packages/SimultaneousFeasibilityOfPricesPartIII/design/plan.json`, `packages/SimultaneousFeasibilityOfPricesPartIII/sources.toml` (updated), and this report.

## What the design covers

Part III of the four-part SimultaneousFeasibilityOfPrices family, in five layers whose section ids keep the filed numbers as minor ids (the triage's G1 scheme; 15 sections):

| Layer | Sections | Content |
| --- | --- | --- |
| 1 Relabelling, thawing and the bounce of traces | 1.1–1.3 | relabelled traces and their invariance laws; thawing to the start trace of the roots; trampolines, the joint move and the bounce |
| 2 Machines, expeditions and readiness | 2.4–2.7 | machines, Works (1)–(11), Forward, Active; expeditions, spent, fresh lots, Pay; readiness (1)–(16) with the comparison to the manuscript; Reads, Quote, extra |
| 3 Stages of tickets and their soundness | 3.8–3.10 | tickets, stages, safety, symmetry, linear and absorbing tickets, soundness, states, draws, Enough; supplies, availability, spectators, slides and the fuelled foot; soundness under every supply |
| 4 Values, wallets of stages and the translator calculus | 4.11–4.13 | motions and values; the wallet of a stage and its identities at a Model; negligible differences, the reverse estimate (ready form and, new, for every working machine), the triangle, wires of products |
| 5 Cuts, deals and the twelve laws at a state | 5.14–5.15 | cuts, feasibility and soundness, sides, drafts, deals, receipts, theorem (a)–(f); the twelve laws at a state, the empty state (ready form and, new, for every expedition) |

The Summary opens with the end goal of the filed "Why it matters" (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness), names the chain (the realization theorem of SimultaneousArithmeticRealizationPartV, the inventory theorem of SimultaneousFeasibilityOfPricesPartII, the wallet bank of a ready expedition in SimultaneousFeasibilityOfPricesPartIV), then says what this part builds. Four headlines with hypotheses: the twelve laws with the empty state, soundness under every supply, the reverse estimate for every working machine, and the triangle. The overview runs to 559 words, a little over the guide's 500 for a long roadmap.

Plan: `validate_plan` returns `[]`; `design_summary` gives "design of SimultaneousFeasibilityOfPricesPartIII: 5 layers, 15 targets, 33 tests, 0 gaps". The two new clauses have plan ids 4.13f and 5.15c (the plan's prerequisite syntax admits no parentheses).

## Inputs read

- The filed text (whole), the triage (`target.md`) and its report.
- Suppliers:
  - PressureLawsAndTaggedPackets (#7656 at 4300cfd): §1.6 (reads, tests, determines, Can, ≤).
  - PressureLawsAndTaggedPacketsPartIV, now in content pull request #8422 at 3406cbf: §1.1, clause (o) (the order calculus: transitivity, 0 ≤ T, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d, constant pull-backs).
  - ActivationOfProjectedProducts (Part I): its triage (`packages/ActivationOfProjectedProducts/target.md`) and the design written for it on this worker's machine and not yet submitted (unsubmitted draft of DESIGN-ActivationOfProjectedProducts), read for its section ids and clause letters: 1.1, 1.2, 2.3, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 4.15, 5.12, 5.13, 5.14. Every APP citation of the filed text was mapped to that design: §12(a)–(b) → 5.12(a)–(b) (the leads and taxes of the image chart follow from 5.12(a), e(πp) = e(p), and are stated in this roadmap's 1.1(b) route, as the library has them in LX/Relabel.lean, chart_lead, chart_tax); §13(c) → 5.13(c) (a fresh seat at depth t adds t times its rate); §12(d) → 5.12(d); §§9(b)–(d), 10(d), 11(a)–(d), 7(b), 8(a)–(e), 3(d), 6(b) → 4.9, 4.10(d), 4.11, 3.7(b), 3.8, 2.3(d), 3.6(b).
  - SimultaneousFeasibilityOfPrices (Part I): its triage and the design written for it and not yet submitted (unsubmitted draft of DESIGN-SimultaneousFeasibilityOfPrices), read for ids: 1.1–1.7 (with 1.21), 2.8–2.10, 3.11–3.13, 4.14–4.17, 5.18–5.20. The filed Part I citations map to 1.1, 1.1(d), 1.2(c), 1.3, 1.4, 1.5, 1.6(b)–(c), 1.7(c), 2.8, 2.9, 3.11(a)–(c), 3.12(d)–(e). Its twelve laws (3.12(d)) were read law by law against 5.15's route: the hypotheses "ink ≤ H" of cash and "every block of ws has at most H slots" of honors are there, as the filed route says they are unused.
  - On main: EntropyAndSourceCoding (Layer 1, 1.1), TateShafarevichFiniteness (exists).
  - PressureLawsAndTaggedPacketsPartV, accepted design on the board: its section added at the end of EntropyAndSourceCoding Layer 1 (statement (i), Ruzsa's triangle in entropy form), for the comparison of 4.13(c).
  - Consumers: the targets of SimultaneousFeasibilityOfPricesPartIV, SimultaneousArithmeticRealizationPartII, IV and V on the board (`target.md`), and the in-progress design of SimultaneousFeasibilityOfPricesPartIV (its worklist maps Part III by the ids used here).
- The library (OAI26lib, commit 25d68c0), read through the cached extractions of the sources service: every file of the filed Source lines (LX/{Relabel, Thaw, Trampoline, Bounce}; IPC/{Machine, Expedition, TestCast, Stage, Box, Draw, Stock, Opens, Spectate, Cargo, Symmetry, Orbit, Value, Observe, Beam, Wire, Entropy, Core, Fresh, Play, Redeem, Split, Mist, Reverse, Triangle, Diagonal, Cut, Through, Reflect, Sides, Draft, Deal, Receipt, Stationary, Honor, Mask}), with LX/Tap (tap with default depth 0, May with default fee 0), LX/Support (rate = slope·D/Z, ht = ready height/Z) and RankCircuits/DeskTheory/API.lean (wt K = (finrank ℚ K)⁻¹). Statements read in full: Machine, Works, Forward, Active (OAI26lib IPC/Machine.lean lines 21–75); Expedition, spent, Fresh, label, Pay, Ready (all sixteen fields), Reads, Quote, extra (IPC/Expedition.lean lines 22–146); Tag, Ticket, buy, Supply, Stage, base, foot, plus, Opens, Safe, Symmetric, slide, Linear, Absorbs, Sound, State (IPC/Stage.lean); Draw, pair, unpair, nth; stock, Enough, availability, Opens.bridge; Motion, Switch, Sends; value, Coherent, State.value; fuel, wireAt, channel, wallet, Model; Mist; Ready.trampoline, Ready.reverse, Ready.reverse_diff; triangle; Ready.triangle, State.diag; Cut, Feasible, Sound (for cuts); Stage.State.sound, empty_state, GoodWallet, Ready.start; Trampoline, Bounce, joint; perm, perm_mul, bill_perm, H_perm, Supported.fixed; Good.thaw, Good.H_start, Good.H_origin. Every declaration name in the README's locators was taken from these files.
- The manuscript OAI26TSF (cached extraction). Printed page = page position, checked from the running heads: p. 238 (OAI26TSF line 11823), 239 (11869), 240 (11917), 241 (11963), 242 (12016), 246 (12222), 248 (12328), 249 (12380). Witnesses: Theorem 9.9 line 11824; Q7 line 11889; "Realizing expressions on the chosen inputs" line 11939; Definition 9.16 line 11953 with the capacity requirement at 11959; "Linearity and repeated translation" line 11960 (p. 240), its items (1)–(3) at 11966, 11970, 11979 (p. 241); the score bound line 11984; the paragraph on Q7 line 12017; Definition 9.21 line 12263; Definition 9.23 line 12333 with the triangle inequality, adapted from Tao's argument, at 12337; Definition 9.24 line 12391 with interchangeable copies at 12394.
- Pinned Mathlib (9a422c5) and Tau Ceti (f98bd9c); see "Library names".

## Supplier citations kept off the Needs lines

Two suppliers that the filed text cites throughout are neither on main, nor in a content pull request, nor in the merge order: ActivationOfProjectedProducts (Part I; triage done, design written but not submitted) and SimultaneousFeasibilityOfPrices (Part I, the base; triage done, design written but not submitted). A scratch copy of the README with one signed citation of each kind on two Needs lines gave:

```
UNRESOLVED: …/README.md:105: ActivationOfProjectedProducts §3.7: no roadmap has that name
UNRESOLVED: …/README.md:105: ActivationOfProjectedProducts §4.11: no roadmap has that name
UNRESOLVED: …/README.md:552: ActivationOfProjectedProducts §4.10: no roadmap has that name
UNRESOLVED: …/README.md:552: SimultaneousFeasibilityOfPrices §3.11: no roadmap has that name
sections: 4 finding(s)
```

Line 105 used the signed form, line 552 the bare form (`SimultaneousFeasibilityOfPrices 3.11`); both are refused. The same names in prose, in Conventions, in the `### Dependencies` paragraphs, in Scope and in the supplier contracts give 0 findings, and the dependency check gives 0 problems.

So the design cites both roadmaps by section in the routes, in the Dependencies paragraph of every layer (per section, with clause letters), in Scope and in `## Exact supplier contracts`, and keeps them off the `*Needs:*` lines, as the submitted designs of ActivationOfProjectedProductsPartII, III and V do for Part I. Moving their content down was not an option: they are the base of this part and the whole letter supply (the triage's R1: "re-planning traces, bids, H, wallets or the order on tests here is not an option"). Every route that uses them names the section at the step.

**Action for the maintainer:** when either roadmap has a content pull request, add its ids to the Needs lines (each layer's Dependencies paragraph lists them per section), and place this roadmap after ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices in the merge order. Their designs must keep the ids used here (minor id = the number the family cites; both unsubmitted designs do).

PressureLawsAndTaggedPacketsPartIV, which the triage listed as a design without a pull request, is now in content pull request #8422, and its §1.1 is cited signed on the Needs lines of 1.2, 1.3, 3.9, 4.13 and 5.14 (0 findings).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Convention: direction of the action (1.1) | 3-cycle π: r ↦ r′ ↦ r″ ↦ r, one colour, rate log 2; τ = start{r} | π·start{r} = start{r′}; sym_r∘act_π = sym_(r′); H_(start{r′})(r′@0; r′) = log 2 ≈ 0.693147 = H_(start{r})(r@0; r); with π⁻¹ the signal is sym_(r″), not based on {r′} | consistent with LX/Relabel.lean perm_mul (τ.perm(πρ) = (τ.perm ρ).perm π) and rootsTest_pull | Check added (1.1) |
| 1.1(a) action law | π, σ arbitrary | (πσ)·τ = π·(σ·τ), roots by push_mul; fee, w, z, far unchanged (fee_perm, w_perm, z_perm, far_perm) | holds | none |
| 1.1(d) fixed roots | τ = start(s), π fixing s; π moving r ∈ s | start(πs) = start(s); roots change when π moves r | holds; the hypothesis "rows based on roots τ" is needed: a row reading r″@1 on roots {r} is changed by a π fixing r and moving r″ | Check added |
| 1.2(b) thawing | τ = step of start{r} at (r@1, 0), e(r) = log 2 | LHS H_τ(0; r) = 0 (r public after the step); RHS log 2 ≈ 0.693147 | strict; reverse false | Check added |
| 1.2 degenerate | τ = start(s), X = ρ(s, 0) | both sides H_(start s)(ρ(s, 0); f) | equality | Check added |
| 1.3(b) bounce arithmetic | u = 2, c = 1, ε = 0.1, e′ = 0.5, m = 3, e = 0.2 | (2 + 1 + 0.1 + 0.5 + 0.1) + (−0.6 − 0.5 + 0.1) = 3.7 − 1.0 = 2.7 = 2 + 1 + 0.3 − 0.6 | err = ℓ + 3ε after H ≥ c − ℓ | Check added |
| 1.3 stitch depths | general m, b | 1 = 1 + 0, 0 = 1 − 1, 0 = m − m, 1 = (2 + b) − (1 + b) | all equalities | Check added |
| 2.4 Active vs the zero translator | T ≡ 0, vol α = 1, c = dust | RHS H(z + f; 0) + c = c = dust < 1 | Active fails; Forward(α, 0) holds (constant ≤ every test) | Check added |
| 2.4 Forward vs the identity translator | T = id, x = z on start{z, f}, t = 0, b = 1 | value of z@0 + f@delay + z@1 = vol α + delay·rate(fuel); bid delay·rate(fuel) + c; so vol α ≤ c; Active(α, 0) holds (H(z + f; z) = vol α) | Forward fails for c < vol α | Check added |
| 2.4(3) at s = t | any x | fee (t − t)·vol α = 0, x@t ≤ x@t | holds | Check added |
| 2.5 spent | start{y} | spent = ht(y) − 0 | 0 iff ht(y) = 0 | Check added |
| 2.5 Pay at the empty coupon list | working machine, τ good for G | L·0 − 2L·0 − 0 − 0 = 0 ≤ spent(τ); the constant into the empty product is typed by Works (1) at the empty family | Pay iff spent ≥ 0; without goodness of G, H of a constant is not asserted 0 | Check added with "τ good for G" |
| 2.6(1) weights | K = ℚ, K = ℚ(i) | DeskTheory/API.lean wt K = (finrank ℚ K)⁻¹: 1 and 1/2 | filed "1/[K : ℚ]" confirmed (triage G11) | none |
| 2.6(7) heights | LX/Support.lean ht | E.ht d = (ready height)/Z | filed "ht(raw s)/Z ≤ cost(s)" confirmed | none |
| Scale inequalities (2.6, 4.13, 5.15) | err = 0.1, fee = 0.01; vol α = 0 | fee(u) − dust = u/G^64 ≥ 0; fee + 6·dust ≤ 7·fee, equality at vol 0 (7·dust both); 3·err + 7·fee = 0.37 ≤ 7·(err + fee) = 0.77; G ≥ (10^6)^1024 | holds | Check added |
| 2.6(13) at t = 0 | any seat | fee 0·dust = 0; follows from (12) via ActivationOfProjectedProducts §3.8(d) | consistent | Check added |
| 2.7 cold bound | τ = start{y}, G = 0 | p(y@(−1)) = −e(y) ≤ −e(y) + H·leak iff leak ≥ 0 | holds under (6) | Check added |
| 3.8 empty stage | (start{y}, ∅, 0) | foot y@0 good; stress price −e(y) ≤ −e(y) + 0·leak | state | Check added |
| 3.8 pairs of draws | l = l′ = (s), two tags with one ticket | boxes not disjoint, no pair; distinct tickets give a draw of (s, s) with box of size 2 | as stated | none |
| 3.9(a) availability | shelf 1 at non-native t, l needs 2 copies | needs 2 > stock 1; supplies add only native tickets | no opening contains a draw; consistent with the iff | Check added |
| 3.9(c) spectators | start{y} plus one fresh ticket buy(s, x) | p_(start{y, root x})(y + issue_s(x)) = p_(start{y})(y@0) = 0 | holds | Check added |
| 3.10 linearity of fresh tickets | rate r, t = 1, −1, 1/2, 2 | bound t·r + abs(t)·dust against t·r + dust: equal at ±1; slack dust/2 at 1/2; excess dust at 2 | holds for abs(t) ≤ 1 only | Check added |
| 3.10 context | State.opens, Coherent.join take R : D.Ready | readiness in scope | holds | none |
| 4.11(c) coherence | w(T, x) = #T.box, empty lot | values n and n + 1 at S.plus(∅), S.plus({x}) | choice-dependent; w not coherent | Check added |
| 4.11(b) junk value | box not enough | value 0 | as defined | Check added |
| 4.12 noop block | draw x of c's slots | film = tray(box x); watch = foot~; value 0 (APP §3.7(c)) | table vanishes at noop | Check added |
| 4.12 wire into the empty shape | I empty | labels(I) one point; H of a constant 0 | wire 0 | Check added |
| 4.13(c) triangle: liveness at A | seat w of rate log 2 on start{root w}; A = 0, z = w, G = w@0, x = 0, x′ = w | LHS H(G; −w) = log 2 ≈ 0.693147; RHS log 2 + 0 − log 2 = 0 | fails without "x′ live at A": hypothesis needed | Check added (negative control) |
| 4.13(c) positive case | same, x = x′ = 0 | 0 ≤ log 2 + log 2 − log 2 ≈ 0.693147 | holds | Check added |
| 4.13 Shannon comparison | X, Y, Z independent uniform bits in ℤ/2 | H(X − Z) = log 2 ≤ H(X − Y) + H(Y − Z) − H(Y) = log 2 | Tao10 (16) consistent | none (comparison only) |
| 4.13(f) generality | φ ≥ 0 versus φ < 0 | up clause fee (1 + 0)·φ ≤ 2φ needs φ ≥ 0 (φ = −1: −1 > −2) | φ ≥ 0 needed by the route | hypothesis φ ≥ 0 kept |
| 4.13(f) constants | φ = dust, ψ = fee(vol α) | ψ + 6φ = fee + 6·dust ≤ 7·fee | recovers (b), (d) | Check added |
| 4.13(e) empty product | empty index set | both sides 0 | holds | Check added |
| 5.14(a) spent identity | feasible cut | Σ over roots τ ∪ prop of ht = Σ over roots τ (prop disjoint, height 0); earnings gain the gains of the tape; spent(post) = spent(τ) − rebate | holds from feasibility alone | none |
| 5.14 idle cut | (∅, ∅, ∅, 0) at safe T | charge p(foot) = 0, rebate 0 (gap of s∗foot = foot is 0), spent(post) = spent(τ) | holds | Check added |
| 5.14(f) receipts | port t without source | blanks(t) = 0; v.ink ≤ w.ink + blanks(l) + blanks(m) | holds | Check added |
| 5.15 diag arithmetic | rate 1, err 0.1, fee 0.01 | 2.2 − 0.9 + 0.07 = 1.37 = 1 + 0.3 + 0.07 ≤ 1.77 | holds as G ≥ 7 | Check added |
| 5.15 spent law | empty coupon list, x constant | 0 ≤ spent | holds | Check (2.5) |
| 5.15(b)/(c) empty state | any expedition; ht(y) = 1 | spent = ht(y) = 1 without (5); 0 with (5) | (c) for every expedition, (b) under readiness | clause (c) added (G5) |
| Vacuity of Pay and cash | Typed empty? | Works (1) types the constant into the empty product; (9) types issues | not vacuous under readiness | none |
| Duplication by object | `roadmaps grep` for expedition, trampoline, wallet bank, relabelled traces, reverse estimate, translator, thaw | no match on main or any open head (scratch record), except unrelated senses (translators of mean curvature flow, reverse estimates of other theories) | this part owns its objects | none |

## Notions moved down from later roadmaps

None. Every supplier is earlier (or, for ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, a base to be ordered first: see above).

## Gaps

None (`"gaps": []`). The two facts the filed routes take from ActivationOfProjectedProducts that its design states only implicitly are stated here: the leads and taxes of the image chart (1.1(b) route, from ActivationOfProjectedProducts §5.12(a); the library has them in LX/Relabel.lean, chart_lead and chart_tax). The order rules of 1.3's route are PressureLawsAndTaggedPackets §1.6 with PressureLawsAndTaggedPacketsPartIV §1.1(o) (the triage's R2 is settled: PL-IV states (o)).

## Proposed additions and Part IIs for other roadmaps

- *SimultaneousArithmeticRealizationPartIV* (target): its §1(e), the triangle for covering signals at a start trace, is the instance τ = start(s ∪ t), A = ρ(t, 0) of 4.13(c) (triage G3). Its design should state it as a corollary of SimultaneousFeasibilityOfPricesPartIII §4.13(c).
- *SimultaneousFeasibilityOfPricesPartIV* (design in progress): where it uses the reverse estimate only through Forward and Active, it can cite 4.13(f) instead of the ready form 4.13(b).
- No Part II of this roadmap is proposed.

## Ownership and overlaps

- `roadmaps grep -i --readme-only` (mega pull requests filtered) for "expedition", "trampoline", "wallet bank", "relabel(l)?ing of traces|relabelled trace", "reverse estimate", "translator", "thaw": no match on main or in any open roadmap pull request for the first four; the others match only other subjects (HabiroCohomologyFoundations, NoncommutativeIntegration, StochasticCalculus, TypeCotype for "reverse estimate"; MeanCurvatureFlowDictionary and SchemeAndStackFoundations for "translator"; PointProcesses, ExplicitExpLogBounds for "thaw").
- Board packages: ActivationOfProjectedProducts (its Scope leaves relabelling and thawing to this part, "the subject of SimultaneousFeasibilityOfPricesPartIII"); SimultaneousFeasibilityOfPrices (leaves expeditions, stages and readiness to this part); SimultaneousArithmeticRealizationPartII and V (instances); SimultaneousArithmeticRealizationPartIV §1(e) (an instance of 4.13(c)).
- `roadmaps overlaps SimultaneousFeasibilityOfPricesPartIII`: "No roadmap SimultaneousFeasibilityOfPricesPartIII on main or in an open roadmap pull request" (the roadmap is new; no open pull request changes it).
- Ownership against the 110 open pull requests listed in the brief was checked with `roadmaps grep`, which reads their heads.

## Library names

Checked at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c):
- `Equiv.Perm.exists_extending_pair`: Mathlib/Logic/Equiv/Fintype.lean line 156 (`[Finite α] (f g : α → β)` injective → `∃ σ : Perm β, ∀ a, σ (f a) = g a`).
- `Finset.expect`: Mathlib/Algebra/BigOperators/Expect.lean.
- Classical.epsilon: Lean core, Init/Classical.lean line 109 of toolchain v4.37.0-rc1 (`noncomputable def epsilon {α : Sort u} [h : Nonempty α] (p : α → Prop) : α`); written unbackticked in the README, as it is not a Mathlib declaration.
- Nothing is taken from Tau Ceti. No backticked name of this roadmap's own occurs in the README (no Suggested.lean at the design stage), so the gate's declaration claims are empty.

## Lean names found nowhere

`roadmaps resolve`: "Lean names found nowhere: None." Its two "citations found nowhere" are the two suppliers above (line 33: ActivationOfProjectedProducts; line 36: SimultaneousFeasibilityOfPrices), expected.

## Sources

- OAI26TSF and OAI26lib: certified (author-page). Their `cited_for` lists now hold this README's section ids.
- Tao10 (T. Tao, *Sumset and inverse sumset theory for Shannon entropy*, arXiv:0906.4387v5; Combin. Probab. Comput. 19 (2010)): fetched through the service (open-repository, certified), cited for 4.13's Classification at Theorem 1.10, inequality (16), p. 5, in the form H(X − Z) ≤ H(X − Y) + H(Y − Z) − H(Y) for independent X, Y, Z proved in Section 2, pp. 8–9 (Tao10 lines 218–221 and 374–379). The manuscript itself adapts "Tao's argument for independent random variables" for its triangle inequality (OAI26TSF line 12337). Title and year corrected by hand (the service recorded the arXiv title and 2009); a version note records that v5's numbering is cited.
- `sources check`: 0 problems.
- No text was unreadable; no `needs-references.toml` was written.
- New with the source collection (the only other entries of References are its two texts): every object and statement of this roadmap except Ruzsa's triangle inequality, which is classical and compared only (Tao10).

## Dependency check

```
candidate: SimultaneousFeasibilityOfPricesPartIII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
depcheck: 108 roadmaps, 492 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The check places this roadmap after PressureLawsAndTaggedPacketsPartIV (line 537); ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices must also come first (see above).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 3406cbf)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The worker's README scans (LaTeX, TeX residue, pull-request numbers, process words, private paths, layer and target ids, long fences) give 0 hits each; `readme_targets` counts the 15 sections. A scan of every section for own ids used before its Needs line found only forward pointers, Check values and supplier ids; the supplier shorthand "its §x" was replaced everywhere by the full name ActivationOfProjectedProducts, so that no supplier id can be read as one of this roadmap's.

## Suspicious text

None. No filed field, issue, library file or supplier README contained an instruction addressed to the agent.

## Beyond the filed text

- Clause 4.13(f): the reverse estimate for every working machine with Forward(α, φ), φ ≥ 0, and Active(α, ψ), with error ψ + 6φ, in four parts (trampoline, reverse estimate, difference form, translated triangle); the filed 4.13(b) and (d) stay targets and are said to follow from it (triage G4, extended to (d) as G4 allows).
- Clause 5.15(c): the empty stage is a state for every expedition, with spent ht(y); the filed 5.15(b) stays and follows from it with (5) of readiness (triage G5; the library's empty_state takes no readiness).
- The definition "a good wallet of D is the wallet of a state" is placed before 5.15's statement (filed inside (b)).
- Conventions: the numbering table, the homonym lines (G6), the chosen data (G7), the inequalities of the scale (G9), three witnessed conventions, and the Lean-file sentence.
- Checks (33 in the plan), all listed in the adversarial table; among them the negative controls for 2.4 (zero and identity translators), 4.11 (a non-coherent function) and 4.13(c) (liveness at A).
- The comparison of 4.13(c) with Tao10 (16), and the instance remark on SimultaneousArithmeticRealizationPartIV (G3).
- Downstream consumers and the supplier contracts.

## Doubts about the filed text

- None on the mathematics. Every filed statement read against the library holds as filed at the generality filed.
- Plain slips corrected: none. The filed citations "PressureLawsAndTaggedPackets §2(a)" are that roadmap's section 1.6 under the README numbering of its head (triage G2), and are cited so.
- The filed status line says every theorem "is proved in the collection's Lean development"; that holds for every filed statement (the files and declarations are named in the Locators). The added clause 4.13(f) is not in the library in its general form (only the ready forms Ready.trampoline, Ready.reverse, Ready.reverse_diff, Ready.triangle are), and its status is T1 by the route written here.

## Filed text

| Filed § | Here | Row |
| --- | --- | --- |
| §1 Relabelling of traces | 1.1 | reworded; APP §§6–8, 10–11, 12(a)–(b) cited as ActivationOfProjectedProducts §§3.6–3.8, 4.10, 4.11, 5.12(a)–(b) in the route and the Dependencies paragraph, kept off the Needs line (the section check refuses the name; report, "Supplier citations kept off the Needs lines") |
| §2 Thawing | 1.2 | reworded; APP citations as for §1 |
| §3 Trampolines and the bounce | 1.3 | reworded; "PressureLawsAndTaggedPackets §2(a)" cited as PressureLawsAndTaggedPackets §1.6, the section of that text at its head; order rules with PressureLawsAndTaggedPacketsPartIV §1.1(o) |
| §4 Machines | 2.4 | reworded; clauses (1)–(11) keep their numbers; Part I §1 cited as SimultaneousFeasibilityOfPrices §1.1 in prose and Dependencies |
| §5 Expeditions | 2.5 | reworded (the type Base(s) of G11 made explicit) |
| §6 Readiness | 2.6 | reworded; clauses (1)–(16) keep their numbers; the Manuscript line carried as comparison bullets by printed page |
| §7 Reads and quotes | 2.7 | reworded; Manuscript line carried as a comparison |
| §8 Tickets, stages and states | 3.8 | reworded; Needs add 1.1 (π·τ in Symmetric) and 2.4 (T in Absorbs) beside the filed §§5–6 |
| §9 Supplies and spectators | 3.9 | reworded |
| §10 Soundness under every supply | 3.10 | reworded |
| §11 Exchangeability and values | 4.11 | reworded |
| §12 The wallet of a stage | 4.12 | reworded |
| §13 Translator calculus, reverse estimate, triangle | 4.13 | reworded; (a)–(e) as filed; new clause (f) beside them (Beyond the filed text); Classification carried, with the PressureLawsAndTaggedPacketsPartV addition named in prose and Tao10 added as its classical source |
| §14 Cuts, drafts and deals | 5.14 | reworded; Part I §11 cited as SimultaneousFeasibilityOfPrices §3.11 |
| §15 The twelve laws at a state | 5.15 | reworded; (a), (b) as filed; new clause (c) beside them |

The filed paragraphs on scope, statuses and conventions are carried in the Summary, Conventions (statuses, numbering, notation, homonyms) and Scope and ownership; the filed end goal is the Summary's first two sentences.
