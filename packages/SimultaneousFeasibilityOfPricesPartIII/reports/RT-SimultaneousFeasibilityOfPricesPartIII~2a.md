<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44916#issuecomment-8050288267 -->
Red team round 2 pass a (claude) of 8537b63

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails for one headline no decision covers: the reverse estimate for every working machine (4.13(f)) is written here; OAI26lib (openai/math, unrefereed) carries only its ready form (IPC/Reverse.lean) and no refereed source states it. The other three headlines and all central notions are carried by OAI26lib (maintainers' decision 1). Field: mathematics. Tao10, compared only: Combin. Probab. Comput. 19 (2010), venue from the manifest. No cited author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 15 passages compared with 3 sources (eleven docstrings of the library, those of Trampoline, Bounce, joint, the header of Thaw, Cut, Feasible, the sound cut, Draft, Mint, Model and value, beside 1.2, 1.3, 4.11, 4.12 and 5.14; items (1)–(3) of OAI26TSF lines 11966–11983 beside the comparison lines of 2.6; Tao10 lines 374–379 beside the Classification of 4.13), none shared beyond five consecutive words ("at two strictly increasing tiers", OAI26TSF lines 11979–11980) and forced terms; largest share OAI26lib, 15 of 27 locators (11 of OAI26TSF, 1 of Tao10); contents compared with OAI26lib, a folder of modules without a table of contents, whose list of files I read: independent, each section drawing on two to nine files and the order of the layers being forced by the Needs 2.5 → 2.4, 2.6 → 2.5, 3.8 → 2.6, 3.10 → 3.9 → 3.8, 4.12 → 4.11 → 3.10, 5.15 → 4.13 → 4.12.

**Research link:** The twelve laws and readiness are the hypotheses behind the family's counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI (2026), on Tate–Shafarevich groups; 4.13(c) is the price counterpart of Ruzsa's triangle inequality in entropy form (Tao, 2010). Rests on the README (Summary, 2.6, 4.13) and on OAI26TSF pp. 238–249 and Tao10 Theorem 1.10.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the headline 4.13(f), the reverse estimate for every working machine, is the roadmap's own generalisation, stated in neither formal development nor any refereed source. No finding. The one finding of round 1 (the free hero flag in 5.14(e)) is repaired and the repair introduced no error. One small correction and one format note, neither blocking. This round I set the statements of 1.1–1.3, 3.9–3.10, 4.11–4.13, 5.14 and 5.15 beside 33 files of the formal library, 22 of which round 1 had left unopened, and found no hypothesis lost or added. The two base roadmaps are still board designs only; that is for the human reviewers.

## Earlier findings at this head

| earlier remark | state | witness at this head |
| --- | --- | --- |
| Round 1, both passes, F01 (P2): the hero flag of the mint in 5.14(e) was quantified freely | repaired | 5.14(e), line 541: "for a port t without source whose stamp has hero flag h, and for 0 < n ≤ stock(give, key t), the wallet of S mints n copies at t with flag h". The route (line 550) now says "that t has no source and that its stamp has flag h are hypotheses". This is the library's `mint` (IPC/Deal.lean: `src : t.stamp.source = none`, `h : t.stamp.hero = hero`, `s : n ≤ stock C.give (.key t)`, `pos : 0 < n`). On the refuting instance (t not a hero, h = hero) the hypothesis is false and nothing is claimed. |
| Round 1, pass a, C01: the ink Check named the bound with blanks "the ink clause of the move" | repaired | Check *The ink of composed receipts*, line 562: "= w.ink + blanks(l ⊔ m), which is at most w.ink + size(l ⊔ m) (blanks never exceed size), the ink clause of the move in (f)". Move asks ink′ ≤ ink + size(l) (Inv/Wallet.lean, `Move.ink`), and `blanks_le` is in IPC/Receipt.lean. |
| Round 1, pass a, C02: the comparison of 4.13 points to a section of EntropyAndSourceCoding that main lacks | disputed by the repair, not re-raised | The text says who adds the section and cites it by title; it is on no Needs line. At the open head of PressureLawsAndTaggedPacketsPartV the section is there (as 1.4 of EntropyAndSourceCoding); main has 1.1–1.3. The comparison rests on Tao10, which I reopened (below). |
| Round 1, pass a, N02 and pass b, C01: three Needs lines omitted sections used | repaired | 4.11, line 409: "§§1.1, 2.6, 3.8, 3.9 and 3.10"; 4.12, line 448: "§§1.1, 2.4, 2.5, 2.6, 3.8, 3.9, 3.10 and 4.11"; 5.14, line 553: "§§1.1, 2.4, 2.5, 2.6, 3.8, 3.9, 3.10, 4.11 and 4.12"; the Dependencies paragraphs agree. 2.4–2.6 need only 2.4, 2.5 and suppliers, so no cycle; the section check reports none. |
| Round 1, pass b, C02: the junk-value Check misdescribed what cash reads | repaired | 4.11, line 418: "only at contexts that are available under its hypotheses: cash, for one, asks the target to be available and reads its ask at the target juxtaposed with the noise context renamed by supply into supplier slots … which is available too". True: Has counts non-native ports only (Inv/Wallet.lean, `Has`), and supply sends every key to a native port. I reread the twelve laws of the base design one by one; noop, rate, cap, diag, core, cash and honors read the table only at available contexts. |
| Round 1, pass b, C03: present tense for consumers without a text | disputed by the repair, not re-raised | SimultaneousFeasibilityOfPricesPartIV is in the merge order after this roadmap; the sentences name consumers, not suppliers. |
| Round 1, both passes, N01: no section sign on the citations of the two bases | settled as not actionable; the reason still holds | Neither base is on main, in an open pull request or in the merge order, so a signed citation cannot resolve. Passed to the human reviewers below. |

New text of the repair, checked: the Check *The flag of a mint is the flag of the port* (line 563) is true (Mint has the field `hero : t.stamp.hero = hero`, so at a non-hero t a mint with flag hero fails and one with flag not hero holds: source none, shelf 0 before since no ticket of S.box shares a slot with a give ticket, one copy after).

## C01 — The diag Check of 5.15 names clause (c) of 4.13 where it means clause (d)

In the Check *The diag arithmetic* (5.15, line 600) the last sentence reads "Without the third ticket, (c) of 4.13 with z = x₁ would need H′(x₁ − Tx₁), which absorption does not bound". Clause (c) of 4.13 has no translator and no entropy on the fuelled trace: its right side is H_τ(G; z − x) + H_τ(G; z − x′) + p_τ(A + z@(−1)). The terms H′(z − Tx) and H′(z − Tx′) are those of (d), which is also the clause the route of diag cites ("by 4.13(d) with A = base({x₂}) and z = x₂", line 585). A reader who opens (c) finds no H′(x₁ − Tx₁). The sentence is true for (d): at z = x₁, x = x₀, x′ = x₁ its right side contains H′(x₁ − Tx₁). It would also be worth saying that (d) does not even apply there, since x′ = x₁ need not be live at A = base({x₁}). Replace "(c) of 4.13" by "(d) of 4.13".

## N01 — Two Needs lines omit a section of this roadmap that the statement uses directly

2.7 defines "of type" by Typed (2.4) and its Needs line (line 272) lists §2.5 only; 4.13(e) is about a safe stage and its foot (3.8) and its Needs line (line 497) lists §§1.3, 2.4, 2.6, 3.9 and 4.12. Both are reached through the listed sections, so no order is wrong; adding §2.4 to 2.7 and §3.8 to 4.13 (and to the Dependencies sentences) would match what round 1 did for 4.11, 4.12 and 5.14.

## The adversarial pass

`Suggested.lean` declares nothing (one import, one module docstring, an empty namespace; no `variable`, no instance), so the table of declarations is empty. Rows are the README's statements, routes and Checks; "lib" marks a comparison with the formal library read as text at commit 25d68c0.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(d) | lib: LEX/Relabel.lean | `perm` = (π.push roots, rows mapped by pull, earned); `perm_start` is `rfl`; `q_perm`, `p_perm`, `H_perm` with `f ∘ π.act`, `gain_perm`, `perm_step`, `perm_enlarge`; `Supported.congr` and `Supported.fixed` ask the rows based on the roots; `Valid.perm`, `Good.perm`, `Discount.perm`, `May.perm`, `Knows.perm` | every clause has its lemma with the same hypotheses | none |
| 1.1, Check on the direction | 3-cycle r ↦ r′ ↦ r″, e = log 2 | sym_r∘act_π = sym_(πr) = sym_r′ (base design 5.12(a)); π⁻¹r = r″; H = log 2 ≈ 0.693147 on both sides | true | none |
| 1.2(a)–(c) | lib: LEX/Thaw.lean | `Good.thaw` (bid of start(roots) for rootsTest + A gives p ≤ x), `Good.H_start`, `Good.H_origin` (s ⊆ roots, f live at rootsTest s 0 on start s) | agree | none |
| 1.2, Check | step of start{r} at (r@1, 0), e(r) = log 2 | ready since r@1 is a foot; after the step r@1 ≤ s∗(r@1) for s ≥ 1, so appended to 0 at fee 0: H_τ(0; r) ≤ 0, and H ≥ 0; right side log 2 | strict | none |
| 1.3, definition and (a), (b) | lib: LEX/Trampoline.lean, LEX/Bounce.lean | seven fields: xknown, pknown, copy at `cap`, forward at ε to depth 1 + b from (x + z)@1 + f@m, up, down at −(1 + b) from z@(−1) + f@(−m), active when roots differ; `joint` bids u + cap + ε + (v + ε); `bounce` gives loss + 3ε | agree | none |
| 1.3(b) arithmetic | u = 2, c = 1, ε = 0.1, e′ = 0.5, m = 3, e = 0.2 | (2 + 1 + 0.1 + 0.5 + 0.1) + (−0.6 − 0.5 + 0.1) = 3.7 − 1.0 = 2.7 = 2 + 1 + 0.3 − 0.6 | true | none |
| 2.4, Checks | T ≡ 0; T = id at t = 0, b = 1, x = z | Active: vol α ≤ 0 + c fails for c < vol α; Forward(α, 0) holds, a constant read lying below every test. Identity: bid delay·rate(fuel) + c for z@0 + f@delay + z@1 of value vol α + delay·rate(fuel) | true | none |
| 2.5, Pay at the empty product | no coupon, x constant | L·0 − 2L·0 − 0 − 0 ≤ spent(τ); S of a product is the sum (base design 1.6(b)), the roll is nonempty | Pay ⇔ spent ≥ 0 | none |
| 2.6, scale Check | err = 0.1, fee = 0.01 | 3·0.1 + 7·0.01 = 0.37 ≤ 7·0.11 = 0.77 ≤ G·0.11, G ≥ 10^6; fee(v) + 6·dust ≤ 7·fee(v) as dust ≤ fee(v) for v ≥ 0 | true | none |
| 3.9(a) | lib: IPC/Opens.lean, IPC/Stock.lean | `Opens.refl`, `Opens.trans`, `Opens.sub`, `Opens.roots`; `Opens.shelf` asks `¬ t.Native` only; `availability` is an iff with `Enough S.box l`; `Opens.bridge` gives V with common openings with T and with U | agree | none |
| 3.9(b)–(e) | lib: IPC/Spectate.lean, IPC/Cargo.lean | `Ticket.Fresh.raw` (location ≤ signal at every depth), `.live` at y + location, `.leak` at fee leak from y@(−1) + location, `.ht` ≤ toll; `good`, `p`, `gain`, `H`, `price` ask Supply τ.roots a, τ.Good X, y ≤ X; `q` asks both validities; `step` asks τ.Ready A B and y ≤ order A B = A + B@0; `spent_plus` asks no safety; `Safe.stress_plus` adds a.card·leak; `burn_live` asks Ready, typed u, u and v live, no condition on the root of f | agree, hypothesis by hypothesis | none |
| 3.10 | lib: IPC/Symmetry.lean (`State.opens`), IPC/Cargo.lean | supplier stamp = (0, source k, not hero, rate(key k), dust) (Inv/Wallet.lean, `tag`), so wrate = rate(s), werr = dust and the absorption bound rate(k) + dust is rate + err of a non-hero port; `Motion.restrict` gives a permutation equal to π on roots τ and the identity on a disjoint finite set | agree | none |
| 3.10, Check | t = 1, −1, 1/2, 2 at rate r | t·r + \|t\|·dust against t·r + dust: equal, equal, slack dust/2, excess dust | \|t\| ≤ 1 needed | none |
| 4.11 | lib: IPC/Orbit.lean, IPC/Value.lean | `Sends` = motion, foot fixed, z_i∘π = w_i, other tickets fixed; `Symmetric.draw`; `Sends.base`; `value` is `Classical.epsilon` under `Enough`, else 0; `Coherent` has `stable` (S safe, S opens T, x in S.box) and `equal` (S safe); `State.value` asks Ready, State, Coherent, Opens, x in T.box | agree | none |
| 4.11(a), base | z = (a, b), w = (b, c), three tickets at one slot | π*tray(box z) = tray(box w) from z_i∘π = w_i; π*foot = foot; cancelling gives π*base(box z) = base(box w) | consistent | none |
| 4.12 | lib: IPC/Observe.lean, IPC/Beam.lean, IPC/Wire.lean, IPC/Entropy.lean, IPC/Core.lean, IPC/Fresh.lean, IPC/Redeem.lean | `watch` = widen(base x.box) + showAt; `Safe.watch_valid` and `Safe.block_good` ask Safe only; `wireAt S f x y` = H(burner; y − T f I x); `channel` uses `S.fuel` with (right (left beam), right beam); `wallet`; `wallet_has` is `Iff.rfl`; `Model.cost`, `.cold`, `.wire_two` (disjoint boxes, f off T.τ.roots), `.ent`, `.full`, `.proj` (right), `.diff`, `.minusK` (zip (beam) 0), `.minusI`, `.rate`; `noquery`; `State.with_noise`; `typed_beam` asks Ready and Safe | agree, the order of the arguments of wire included | none |
| 4.13(a), (e) | lib: IPC/Mist.lean, IPC/Split.lean | `Mist` = for every trace and depth, (x − y)@d appended to 0; `Mist.H` asks Good G and both live; `Safe.wire_pi` asks Ready, Safe, f off roots, x typed, x and y live at the foot | agree | none |
| 4.13(b), (c), (d) | lib: IPC/Reverse.lean, IPC/Triangle.lean, IPC/Diagonal.lean | `trampoline` with (delay·b, b, vol, fee vol, 2·dust), \|b\| ≤ 1, vol ≤ H; `reverse`, `reverse_diff` with 7·fee; `triangle` asks A.stamp 0 = A, G = A + tap z, Good G, x and y live at A, nothing of D; `Ready.triangle` adds 7·fee | agree | none |
| 4.13(c), Check | start{root w}, alphabet ℤ/2, rate log 2, A = 0, z = w; (x, x′) = (0, w), then (0, 0) | first: left log 2 ≈ 0.693147, right log 2 + 0 − log 2 = 0, and w is not live at 0; second: 0 ≤ 0.693147 | "live at A" needed | none |
| 4.13(f)(i) | Forward(α, φ) at (1, b), (1, 0), (−1, −b), \|b\| ≤ 1 | fees (1 + \|b\|)φ, φ, (1 + \|b\|)φ, each ≤ 2φ iff φ ≥ 0; down reads f at delay·(−b) = −m and T z at −1 − b; copy by 2.4(3) at fee (1 − 0)·vol α; activation is Active(α, ψ) | a trampoline with c = vol α, ℓ = ψ, ε = 2φ | none |
| 4.13(f)(ii)–(iv) | b = 0, m = 0; A′ = A + f on τ + {f} | bounce: p_τ(G@0 + x@1) ≤ p(G@0 + x + f + (Tx)@1) + ψ + 6φ; x@0 free since live at G. (iv): A′@0 = A′, A′ + z = G + f, Tx live at x + f hence at A + f, p_(τ+{f})(A + f + z@(−1)) = p_τ(A + z@(−1)) + 0·rate(fuel) | hold; at φ = dust, ψ = fee(vol α): fee + 6·dust ≤ 7·fee, the library's constant | none |
| 5.14, definitions and (a)–(f) | lib: IPC/Cut.lean, IPC/Through.lean, IPC/Reflect.lean, IPC/Sides.lean, IPC/Draft.lean, IPC/Deal.lean, IPC/Receipt.lean; LEX/Step.lean | `charge` = p_foyer(order freeze hold) and order = freeze + hold@0 = tape; `Feasible` nine fields; `base`, `foot`, `spent` from Feasible alone; `good`, `ready`, `safe` add Safe; `through_more` with s disjoint from the roots of the foyer; `linear` asks T.Sound; `absorb` asks Ready; `post_sound` asks Ready, C.Sound, T.Sound; `motion` asks nothing of C or T; `feasible` at a side asks no safety, `post` and `charge` ask Ready and Safe; `precise`, `spent`, `papers`; `state`, `side`, `spent`, `mint`, `receipt`, `pair`; `with_mint`, `with_mint_extra`, `then_mint` | agree | none |
| 5.14, idle cut | (∅, ∅, ∅, 0) at a safe T | hold = tape = foot; charge = p_τ(foot) = 0; gap(s∗foot) = gap(foot@0) = 0, so rebate 0; spent(post) = spent(τ) − 0 | true | none |
| 5.14, ink Check | t without source | not native (a native port has a source), so owned and blanks(t) = 0: v.ink ≤ w.ink + blanks(l) + blanks(m) ≤ w.ink + size(l ⊔ m) | true | none |
| 5.15(a)–(c) | lib: IPC/Stationary.lean, IPC/Diagonal.lean, IPC/Split.lean, IPC/Redeem.lean, IPC/Core.lean, IPC/Entropy.lean | `State.sound` from Ready; `empty_state` with no Ready; `Ready.start` (ink 0, spent 0); `Sound.diagonal` asks a non-hero port, vol ≤ M, three tickets with the third distinct from the two others; `State.cash` asks at most H coupons, a target without native port, available; `State.wire_nil` is ≤ 0 | agree | none |
| 5.15, diag | rate 1, err 0.1, fee 0.01 | 2·1.1 + (−1 + 0.1) + 0.07 = 1.37 ≤ 1 + 7·0.11 = 1.77 ≤ 1 + G·0.11 | true; last sentence mislabelled | C01 |
| 5.15(c) | any D | foot y@0 on start{y}; p(y@(−1)) = −e(y) ≤ −e(y) + 0·leak; spent = ht(y) − 0 | a state without readiness; spent 0 iff ht(y) = 0 | none |
| Conventions, scale | base design 1.5 | G ≥ L^32 ≥ l^1024 ≥ (10^6)^1024 > 7; M ≥ G^64 ≥ 1, so M ≤ M^(J^4) = H; dust = 1/H > 0 | true | none |
| 4.11, junk value | the twelve laws of the base design 3.12(d) | invariant alone reads unavailable contexts, at 0 ≤ 0 or 0 = 0 (same bag); the hypothesis of honors makes back ⊔ μ(l) available for every fitting l, and Has passes to factors | true | none |

## Supplier citations

"In no tree" means: neither on main, nor in an open pull request of the roadmap repository, nor in the merge order; the text read is the roadmap's design as last submitted to the board (ActivationOfProjectedProducts as first submitted, SimultaneousFeasibilityOfPrices after its second repair), each section opened and its clause letters matched to the use. The two PressureLaws roadmaps were read at their open heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs |
| 1.1 | ActivationOfProjectedProducts 2.5 | in no tree; its design on the board, as submitted | yes | leads, taxes, the extended increment |
| 1.1 | ActivationOfProjectedProducts 3.6 | in no tree; its design on the board, as submitted | yes | (b): rows, traces, start(s), τ + s, bills |
| 1.1 | ActivationOfProjectedProducts 3.7 | in no tree; its design on the board, as submitted | yes | limits, q, p, valid, feet; (b) q ≤ every bill; (c) retiming, value 0 at depth 0; (d) homogeneity |
| 1.1 | ActivationOfProjectedProducts 3.8 | in no tree; its design on the board, as submitted | yes | (a) bids and the stitch of a bid with a cold bid; (c) appending; (d) knowledge, liveness; (e) validity, monotone values |
| 1.1 | ActivationOfProjectedProducts 4.9 | in no tree; its design on the board, as submitted | yes | (b) value d·Σe(r) of ρ(s, d); (c) based tests known; (d) independent parts, spectators |
| 1.1 | ActivationOfProjectedProducts 4.10 | in no tree; its design on the board, as submitted | yes | ready pairs, order A + B@0, charge, steps; (b) gap and gain ≥ 0; (d) secant bound, publication |
| 1.1 | ActivationOfProjectedProducts 4.11 | in no tree; its design on the board, as submitted | yes | (a) bids; (b) furnishing; (c) comparison, functions, pairs, constants; (d) independent parts |
| 1.1 | ActivationOfProjectedProducts 5.12 | in no tree; its design on the board, as submitted | yes | (a) action sym_r∘act_π = sym_(πr); (b) image charts; (c) seats, e(root) = rate, ht(root) = ht/Z; (d) fresh batches, extension fixing a finite set |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, sums, f@d ≤ T iff T determines f at depth d, constants |
| 1.2 | ActivationOfProjectedProducts 3.6 | in no tree; its design on the board, as submitted | yes | (b): rows, traces, start(s), τ + s, bills |
| 1.2 | ActivationOfProjectedProducts 3.7 | in no tree; its design on the board, as submitted | yes | limits, q, p, valid, feet; (b) q ≤ every bill; (c) retiming, value 0 at depth 0; (d) homogeneity |
| 1.2 | ActivationOfProjectedProducts 3.8 | in no tree; its design on the board, as submitted | yes | (a) bids and the stitch of a bid with a cold bid; (c) appending; (d) knowledge, liveness; (e) validity, monotone values |
| 1.2 | ActivationOfProjectedProducts 4.9 | in no tree; its design on the board, as submitted | yes | (b) value d·Σe(r) of ρ(s, d); (c) based tests known; (d) independent parts, spectators |
| 1.2 | ActivationOfProjectedProducts 4.10 | in no tree; its design on the board, as submitted | yes | ready pairs, order A + B@0, charge, steps; (b) gap and gain ≥ 0; (d) secant bound, publication |
| 1.2 | ActivationOfProjectedProducts 4.11 | in no tree; its design on the board, as submitted | yes | (a) bids; (b) furnishing; (c) comparison, functions, pairs, constants; (d) independent parts |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, sums, f@d ≤ T iff T determines f at depth d, constants |
| 1.3 | ActivationOfProjectedProducts 2.3 | in no tree; its design on the board, as submitted | yes | (d): the stitched class, the stitch inequality, pull-backs |
| 1.3 | ActivationOfProjectedProducts 3.7 | in no tree; its design on the board, as submitted | yes | limits, q, p, valid, feet; (b) q ≤ every bill; (c) retiming, value 0 at depth 0; (d) homogeneity |
| 1.3 | ActivationOfProjectedProducts 3.8 | in no tree; its design on the board, as submitted | yes | (a) bids and the stitch of a bid with a cold bid; (c) appending; (d) knowledge, liveness; (e) validity, monotone values |
| 1.3 | ActivationOfProjectedProducts 4.9 | in no tree; its design on the board, as submitted | yes | (b) value d·Σe(r) of ρ(s, d); (c) based tests known; (d) independent parts, spectators |
| 1.3 | ActivationOfProjectedProducts 4.11 | in no tree; its design on the board, as submitted | yes | (a) bids; (b) furnishing; (c) comparison, functions, pairs, constants; (d) independent parts |
| 1.3 | ActivationOfProjectedProducts 5.12 | in no tree; its design on the board, as submitted | yes | (a) action sym_r∘act_π = sym_(πr); (b) image charts; (c) seats, e(root) = rate, ht(root) = ht/Z; (d) fresh batches, extension fixing a finite set |
| 1.3 | ActivationOfProjectedProducts 5.13 | in no tree; its design on the board, as submitted | yes | (c): a fresh seat at depth t adds t·rate and keeps feet |
| 2.4 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs |
| 2.4 | ActivationOfProjectedProducts 1.2 | in no tree; its design on the board, as submitted | yes | (a): charts, rate(d) = e(d)·D/Z, ht(root) = ht(station)/Z |
| 2.4 | ActivationOfProjectedProducts 3.6 | in no tree; its design on the board, as submitted | yes | (b): rows, traces, start(s), τ + s, bills |
| 2.4 | ActivationOfProjectedProducts 3.7 | in no tree; its design on the board, as submitted | yes | limits, q, p, valid, feet; (b) q ≤ every bill; (c) retiming, value 0 at depth 0; (d) homogeneity |
| 2.4 | ActivationOfProjectedProducts 3.8 | in no tree; its design on the board, as submitted | yes | (a) bids and the stitch of a bid with a cold bid; (c) appending; (d) knowledge, liveness; (e) validity, monotone values |
| 2.4 | ActivationOfProjectedProducts 4.9 | in no tree; its design on the board, as submitted | yes | (b) value d·Σe(r) of ρ(s, d); (c) based tests known; (d) independent parts, spectators |
| 2.4 | ActivationOfProjectedProducts 4.11 | in no tree; its design on the board, as submitted | yes | (a) bids; (b) furnishing; (c) comparison, functions, pairs, constants; (d) independent parts |
| 2.4 | ActivationOfProjectedProducts 5.12 | in no tree; its design on the board, as submitted | yes | (a) action sym_r∘act_π = sym_(πr); (b) image charts; (c) seats, e(root) = rate, ht(root) = ht/Z; (d) fresh batches, extension fixing a finite set |
| 2.4 | SimultaneousFeasibilityOfPrices 1.1 | in no tree; its design on the board, after its second repair | yes | (a) grids, shapes, labels, Hom, vol; (c) contexts, reveals, renamings; (d) clocks, tables, ent; (e) catalogs |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs |
| 2.5 | ActivationOfProjectedProducts 1.1 | in no tree; its design on the board, as submitted | yes | environments with a number field, D, Z, roots, Ω |
| 2.5 | ActivationOfProjectedProducts 2.3 | in no tree; its design on the board, as submitted | yes | (d): the stitched class, the stitch inequality, pull-backs |
| 2.5 | ActivationOfProjectedProducts 3.6 | in no tree; its design on the board, as submitted | yes | (b): rows, traces, start(s), τ + s, bills |
| 2.5 | ActivationOfProjectedProducts 3.8 | in no tree; its design on the board, as submitted | yes | (a) bids and the stitch of a bid with a cold bid; (c) appending; (d) knowledge, liveness; (e) validity, monotone values |
| 2.5 | ActivationOfProjectedProducts 4.11 | in no tree; its design on the board, as submitted | yes | (a) bids; (b) furnishing; (c) comparison, functions, pairs, constants; (d) independent parts |
| 2.5 | ActivationOfProjectedProducts 5.12 | in no tree; its design on the board, as submitted | yes | (a) action sym_r∘act_π = sym_(πr); (b) image charts; (c) seats, e(root) = rate, ht(root) = ht/Z; (d) fresh batches, extension fixing a finite set |
| 2.5 | SimultaneousFeasibilityOfPrices 1.1 | in no tree; its design on the board, after its second repair | yes | (a) grids, shapes, labels, Hom, vol; (c) contexts, reveals, renamings; (d) clocks, tables, ent; (e) catalogs |
| 2.5 | SimultaneousFeasibilityOfPrices 1.4 | in no tree; its design on the board, after its second repair | yes | (a) blocks, noop, products; (b) bundles, fuse |
| 2.5 | SimultaneousFeasibilityOfPrices 1.5 | in no tree; its design on the board, after its second repair | yes | scale; H = M^(J^4), dust, fee; (b) G ≥ 10^6 |
| 2.5 | SimultaneousFeasibilityOfPrices 1.6 | in no tree; its design on the board, after its second repair | yes | (a) rolls; (b) coupons, products with S summed, ask; (c) palettes, cost ≥ 0, wt ≥ 0 |
| 2.6 | ActivationOfProjectedProducts 3.8 | in no tree; its design on the board, as submitted | yes | (a) bids and the stitch of a bid with a cold bid; (c) appending; (d) knowledge, liveness; (e) validity, monotone values |
| 2.6 | ActivationOfProjectedProducts 4.11 | in no tree; its design on the board, as submitted | yes | (a) bids; (b) furnishing; (c) comparison, functions, pairs, constants; (d) independent parts |
| 2.6 | ActivationOfProjectedProducts 5.12 | in no tree; its design on the board, as submitted | yes | (a) action sym_r∘act_π = sym_(πr); (b) image charts; (c) seats, e(root) = rate, ht(root) = ht/Z; (d) fresh batches, extension fixing a finite set |
| 2.6 | SimultaneousFeasibilityOfPrices 1.5 | in no tree; its design on the board, after its second repair | yes | scale; H = M^(J^4), dust, fee; (b) G ≥ 10^6 |
| 2.6 | SimultaneousFeasibilityOfPrices 1.6 | in no tree; its design on the board, after its second repair | yes | (a) rolls; (b) coupons, products with S summed, ask; (c) palettes, cost ≥ 0, wt ≥ 0 |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs |
| 2.7 | ActivationOfProjectedProducts 3.7 | in no tree; its design on the board, as submitted | yes | limits, q, p, valid, feet; (b) q ≤ every bill; (c) retiming, value 0 at depth 0; (d) homogeneity |
| 2.7 | ActivationOfProjectedProducts 4.9 | in no tree; its design on the board, as submitted | yes | (b) value d·Σe(r) of ρ(s, d); (c) based tests known; (d) independent parts, spectators |
| 2.7 | SimultaneousFeasibilityOfPrices 1.1 | in no tree; its design on the board, after its second repair | yes | (a) grids, shapes, labels, Hom, vol; (c) contexts, reveals, renamings; (d) clocks, tables, ent; (e) catalogs |
| 2.7 | SimultaneousFeasibilityOfPrices 1.2 | in no tree; its design on the board, after its second repair | yes | (c): token catalog and offer |
| 2.7 | SimultaneousFeasibilityOfPrices 1.4 | in no tree; its design on the board, after its second repair | yes | (a) blocks, noop, products; (b) bundles, fuse |
| 2.7 | SimultaneousFeasibilityOfPrices 1.5 | in no tree; its design on the board, after its second repair | yes | scale; H = M^(J^4), dust, fee; (b) G ≥ 10^6 |
| 2.7 | SimultaneousFeasibilityOfPrices 1.7 | in no tree; its design on the board, after its second repair | yes | menus, fits, extras; (c) Prices with the convex hull |
| 3.8 | ActivationOfProjectedProducts 3.7 | in no tree; its design on the board, as submitted | yes | limits, q, p, valid, feet; (b) q ≤ every bill; (c) retiming, value 0 at depth 0; (d) homogeneity |
| 3.8 | ActivationOfProjectedProducts 3.8 | in no tree; its design on the board, as submitted | yes | (a) bids and the stitch of a bid with a cold bid; (c) appending; (d) knowledge, liveness; (e) validity, monotone values |
| 3.8 | ActivationOfProjectedProducts 4.9 | in no tree; its design on the board, as submitted | yes | (b) value d·Σe(r) of ρ(s, d); (c) based tests known; (d) independent parts, spectators |
| 3.8 | ActivationOfProjectedProducts 4.11 | in no tree; its design on the board, as submitted | yes | (a) bids; (b) furnishing; (c) comparison, functions, pairs, constants; (d) independent parts |
| 3.8 | ActivationOfProjectedProducts 5.12 | in no tree; its design on the board, as submitted | yes | (a) action sym_r∘act_π = sym_(πr); (b) image charts; (c) seats, e(root) = rate, ht(root) = ht/Z; (d) fresh batches, extension fixing a finite set |
| 3.8 | SimultaneousFeasibilityOfPrices 1.1 | in no tree; its design on the board, after its second repair | yes | (a) grids, shapes, labels, Hom, vol; (c) contexts, reveals, renamings; (d) clocks, tables, ent; (e) catalogs |
| 3.8 | SimultaneousFeasibilityOfPrices 1.6 | in no tree; its design on the board, after its second repair | yes | (a) rolls; (b) coupons, products with S summed, ask; (c) palettes, cost ≥ 0, wt ≥ 0 |
| 3.8 | SimultaneousFeasibilityOfPrices 3.11 | in no tree; its design on the board, after its second repair | yes | (a) stamps, ports, W, supply, native, wrate, werr, toll; (b) wallets, needs, Has; (c) Move, Mint, quotes; (d) availability |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, sums, f@d ≤ T iff T determines f at depth d, constants |
| 3.9 | ActivationOfProjectedProducts 3.7 | in no tree; its design on the board, as submitted | yes | limits, q, p, valid, feet; (b) q ≤ every bill; (c) retiming, value 0 at depth 0; (d) homogeneity |
| 3.9 | ActivationOfProjectedProducts 3.8 | in no tree; its design on the board, as submitted | yes | (a) bids and the stitch of a bid with a cold bid; (c) appending; (d) knowledge, liveness; (e) validity, monotone values |
| 3.9 | ActivationOfProjectedProducts 4.9 | in no tree; its design on the board, as submitted | yes | (b) value d·Σe(r) of ρ(s, d); (c) based tests known; (d) independent parts, spectators |
| 3.9 | ActivationOfProjectedProducts 4.10 | in no tree; its design on the board, as submitted | yes | ready pairs, order A + B@0, charge, steps; (b) gap and gain ≥ 0; (d) secant bound, publication |
| 3.9 | ActivationOfProjectedProducts 4.11 | in no tree; its design on the board, as submitted | yes | (a) bids; (b) furnishing; (c) comparison, functions, pairs, constants; (d) independent parts |
| 3.9 | ActivationOfProjectedProducts 5.12 | in no tree; its design on the board, as submitted | yes | (a) action sym_r∘act_π = sym_(πr); (b) image charts; (c) seats, e(root) = rate, ht(root) = ht/Z; (d) fresh batches, extension fixing a finite set |
| 3.9 | ActivationOfProjectedProducts 5.13 | in no tree; its design on the board, as submitted | yes | (c): a fresh seat at depth t adds t·rate and keeps feet |
| 3.9 | SimultaneousFeasibilityOfPrices 3.11 | in no tree; its design on the board, after its second repair | yes | (a) stamps, ports, W, supply, native, wrate, werr, toll; (b) wallets, needs, Has; (c) Move, Mint, quotes; (d) availability |
| 3.10 | ActivationOfProjectedProducts 5.12 | in no tree; its design on the board, as submitted | yes | (a) action sym_r∘act_π = sym_(πr); (b) image charts; (c) seats, e(root) = rate, ht(root) = ht/Z; (d) fresh batches, extension fixing a finite set |
| 3.10 | ActivationOfProjectedProducts 5.13 | in no tree; its design on the board, as submitted | yes | (c): a fresh seat at depth t adds t·rate and keeps feet |
| 3.10 | SimultaneousFeasibilityOfPrices 3.11 | in no tree; its design on the board, after its second repair | yes | (a) stamps, ports, W, supply, native, wrate, werr, toll; (b) wallets, needs, Has; (c) Move, Mint, quotes; (d) availability |
| 4.11 | ActivationOfProjectedProducts 5.12 | in no tree; its design on the board, as submitted | yes | (a) action sym_r∘act_π = sym_(πr); (b) image charts; (c) seats, e(root) = rate, ht(root) = ht/Z; (d) fresh batches, extension fixing a finite set |
| 4.11 | SimultaneousFeasibilityOfPrices 2.9 | in no tree; its design on the board, after its second repair | yes | (a): reindexings preserve bags of slots |
| 4.11 | SimultaneousFeasibilityOfPrices 3.11 | in no tree; its design on the board, after its second repair | yes | (a) stamps, ports, W, supply, native, wrate, werr, toll; (b) wallets, needs, Has; (c) Move, Mint, quotes; (d) availability |
| 4.12 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs |
| 4.12 | ActivationOfProjectedProducts 3.7 | in no tree; its design on the board, as submitted | yes | limits, q, p, valid, feet; (b) q ≤ every bill; (c) retiming, value 0 at depth 0; (d) homogeneity |
| 4.12 | ActivationOfProjectedProducts 3.8 | in no tree; its design on the board, as submitted | yes | (a) bids and the stitch of a bid with a cold bid; (c) appending; (d) knowledge, liveness; (e) validity, monotone values |
| 4.12 | ActivationOfProjectedProducts 4.9 | in no tree; its design on the board, as submitted | yes | (b) value d·Σe(r) of ρ(s, d); (c) based tests known; (d) independent parts, spectators |
| 4.12 | ActivationOfProjectedProducts 4.11 | in no tree; its design on the board, as submitted | yes | (a) bids; (b) furnishing; (c) comparison, functions, pairs, constants; (d) independent parts |
| 4.12 | ActivationOfProjectedProducts 5.12 | in no tree; its design on the board, as submitted | yes | (a) action sym_r∘act_π = sym_(πr); (b) image charts; (c) seats, e(root) = rate, ht(root) = ht/Z; (d) fresh batches, extension fixing a finite set |
| 4.12 | SimultaneousFeasibilityOfPrices 1.1 | in no tree; its design on the board, after its second repair | yes | (a) grids, shapes, labels, Hom, vol; (c) contexts, reveals, renamings; (d) clocks, tables, ent; (e) catalogs |
| 4.12 | SimultaneousFeasibilityOfPrices 1.3 | in no tree; its design on the board, after its second repair | yes | (a) reindexings; (b) Invariant; (c) LocalCore |
| 4.12 | SimultaneousFeasibilityOfPrices 1.4 | in no tree; its design on the board, after its second repair | yes | (a) blocks, noop, products; (b) bundles, fuse |
| 4.12 | SimultaneousFeasibilityOfPrices 3.11 | in no tree; its design on the board, after its second repair | yes | (a) stamps, ports, W, supply, native, wrate, werr, toll; (b) wallets, needs, Has; (c) Move, Mint, quotes; (d) availability |
| 4.13 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs |
| 4.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, sums, f@d ≤ T iff T determines f at depth d, constants |
| 4.13 | ActivationOfProjectedProducts 2.3 | in no tree; its design on the board, as submitted | yes | (d): the stitched class, the stitch inequality, pull-backs |
| 4.13 | ActivationOfProjectedProducts 3.8 | in no tree; its design on the board, as submitted | yes | (a) bids and the stitch of a bid with a cold bid; (c) appending; (d) knowledge, liveness; (e) validity, monotone values |
| 4.13 | ActivationOfProjectedProducts 4.11 | in no tree; its design on the board, as submitted | yes | (a) bids; (b) furnishing; (c) comparison, functions, pairs, constants; (d) independent parts |
| 4.13 | ActivationOfProjectedProducts 5.13 | in no tree; its design on the board, as submitted | yes | (c): a fresh seat at depth t adds t·rate and keeps feet |
| 5.14 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, sums, f@d ≤ T iff T determines f at depth d, constants |
| 5.14 | ActivationOfProjectedProducts 3.7 | in no tree; its design on the board, as submitted | yes | limits, q, p, valid, feet; (b) q ≤ every bill; (c) retiming, value 0 at depth 0; (d) homogeneity |
| 5.14 | ActivationOfProjectedProducts 3.8 | in no tree; its design on the board, as submitted | yes | (a) bids and the stitch of a bid with a cold bid; (c) appending; (d) knowledge, liveness; (e) validity, monotone values |
| 5.14 | ActivationOfProjectedProducts 4.9 | in no tree; its design on the board, as submitted | yes | (b) value d·Σe(r) of ρ(s, d); (c) based tests known; (d) independent parts, spectators |
| 5.14 | ActivationOfProjectedProducts 4.10 | in no tree; its design on the board, as submitted | yes | ready pairs, order A + B@0, charge, steps; (b) gap and gain ≥ 0; (d) secant bound, publication |
| 5.14 | ActivationOfProjectedProducts 4.11 | in no tree; its design on the board, as submitted | yes | (a) bids; (b) furnishing; (c) comparison, functions, pairs, constants; (d) independent parts |
| 5.14 | ActivationOfProjectedProducts 5.12 | in no tree; its design on the board, as submitted | yes | (a) action sym_r∘act_π = sym_(πr); (b) image charts; (c) seats, e(root) = rate, ht(root) = ht/Z; (d) fresh batches, extension fixing a finite set |
| 5.14 | SimultaneousFeasibilityOfPrices 3.11 | in no tree; its design on the board, after its second repair | yes | (a) stamps, ports, W, supply, native, wrate, werr, toll; (b) wallets, needs, Has; (c) Move, Mint, quotes; (d) availability |
| 5.15 | ActivationOfProjectedProducts 2.3 | in no tree; its design on the board, as submitted | yes | (d): the stitched class, the stitch inequality, pull-backs |
| 5.15 | ActivationOfProjectedProducts 3.7 | in no tree; its design on the board, as submitted | yes | limits, q, p, valid, feet; (b) q ≤ every bill; (c) retiming, value 0 at depth 0; (d) homogeneity |
| 5.15 | ActivationOfProjectedProducts 3.8 | in no tree; its design on the board, as submitted | yes | (a) bids and the stitch of a bid with a cold bid; (c) appending; (d) knowledge, liveness; (e) validity, monotone values |
| 5.15 | ActivationOfProjectedProducts 4.9 | in no tree; its design on the board, as submitted | yes | (b) value d·Σe(r) of ρ(s, d); (c) based tests known; (d) independent parts, spectators |
| 5.15 | ActivationOfProjectedProducts 4.11 | in no tree; its design on the board, as submitted | yes | (a) bids; (b) furnishing; (c) comparison, functions, pairs, constants; (d) independent parts |
| 5.15 | SimultaneousFeasibilityOfPrices 1.21 | in no tree; its design on the board, after its second repair | yes | stitched tests on any Ω; (b) pull-backs |
| 5.15 | SimultaneousFeasibilityOfPrices 1.3 | in no tree; its design on the board, after its second repair | yes | (a) reindexings; (b) Invariant; (c) LocalCore |
| 5.15 | SimultaneousFeasibilityOfPrices 1.4 | in no tree; its design on the board, after its second repair | yes | (a) blocks, noop, products; (b) bundles, fuse |
| 5.15 | SimultaneousFeasibilityOfPrices 1.5 | in no tree; its design on the board, after its second repair | yes | scale; H = M^(J^4), dust, fee; (b) G ≥ 10^6 |
| 5.15 | SimultaneousFeasibilityOfPrices 1.6 | in no tree; its design on the board, after its second repair | yes | (a) rolls; (b) coupons, products with S summed, ask; (c) palettes, cost ≥ 0, wt ≥ 0 |
| 5.15 | SimultaneousFeasibilityOfPrices 2.9 | in no tree; its design on the board, after its second repair | yes | (a): reindexings preserve bags of slots |
| 5.15 | SimultaneousFeasibilityOfPrices 3.11 | in no tree; its design on the board, after its second repair | yes | (a) stamps, ports, W, supply, native, wrate, werr, toll; (b) wallets, needs, Has; (c) Move, Mint, quotes; (d) availability |
| 5.15 | SimultaneousFeasibilityOfPrices 3.12 | in no tree; its design on the board, after its second repair | yes | (d) the twelve laws; (e) the wallet bank |

## Automatic checks

The dependency check:

    depcheck: 124 roadmaps, 563 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (open head 4300cfd); PressureLawsAndTaggedPacketsPartIV (open head 80c867c)
    sections: 0 finding(s) against b6549e75f45e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Both say nothing about the two base roadmaps, whose citations carry no section sign; the table above is the check of those 106 citations by hand.

## Verified sound

- Read: every line of `packages/SimultaneousFeasibilityOfPricesPartIII/README.md` (687 lines) and of `Suggested.lean` (48 lines). Declarations read: 0 (one import, one module docstring, an empty namespace; no `sorry`, no `set_option`, no `lemma`, nothing to compare by `#check`; no Lean was run). Targets read: 15 sections with every clause, route, Check and comparison; the 31 Checks and 3 convention witnesses each read against its section and the base designs, all true, one with a wrong clause letter (C01); the values recomputed are in the table above.
- Headlines: the twelve laws at a state with the empty state (5.15), soundness under every supply (3.10), the reverse estimate (4.13(f)(ii), ready form 4.13(b)), the triangle (4.13(c)). None is statable at the pins: the pinned Mathlib and Tau Ceti have no structure named Expedition, Trampoline, Palette, Wallet, Trace or Machine (grep by object; the only hits are eight local structures named `Stage` in seven Tau Ceti files on resolutions, flat modules, back-and-forth chains, CW towers, descriptive set theory and measure theory, unrelated). The docstring names each headline and the carriers it lacks. Nothing in the file is padding.
- Formal library, opened this round at commit 25d68c0 (33 files): LEX/Relabel, Thaw, Trampoline, Bounce, Step; IPC/Opens, Stock, Spectate, Cargo, Symmetry, Orbit, Value, Observe, Beam, Wire, Entropy, Core, Fresh, Redeem, Mist, Split, Reverse, Triangle, Diagonal, Cut, Through, Reflect, Sides, Draft, Deal, Receipt, Stationary; Inv/Wallet. Every declaration name the Locators lines of 1.1–1.3, 3.9, 3.10, 4.11–4.13, 5.14 and 5.15 give for these files is there (those of Honor, Mask and Play aside, not opened), and each statement of the README agrees with its declaration in hypotheses, constants and direction.
- The two clauses the library does not state: 4.13(f) recomputed clause by clause from Forward, Active, 2.4(3), (6), (10) and the bounce (table); 5.15(c) is the library's `empty_state`, which takes no readiness.
- Locators verified this round, 10: OAI26TSF Theorem 9.9 (OAI26TSF line 11824, p. 238); "Realizing expressions on the chosen inputs" (line 11939, p. 240); Definition 9.16 (line 11953, p. 240); "Linearity and repeated translation" with items (1)–(3) and the reverse estimate as a requirement (lines 11960–11983, pp. 240–241, the printed number 241 read in the running head at line 11963); the score bound (line 11984, p. 241); Definitions 9.21, 9.23, 9.24 (lines 12263, 12333, 12391; pp. 246, 248, 249). Tao10 Theorem 1.10, (16) (Tao10 lines 218–221) and the entropy form H(X − Z) ≤ H(X − Y) + H(Y − Z) − H(Y) for independent X, Y, Z at the head of its proof (lines 374–376). Q7 and the paragraph on Q7 were verified in round 1 and not reopened.
- Sibling citations checked: 118 Needs items (table). PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1(o) exist at their open heads and both roadmaps stand before this one in the merge order. The prose citations with clause letters (the Conventions, the routes, the contract list) were matched against the base designs: ActivationOfProjectedProducts 1.1, 1.2(a), 2.3(d), 2.5, 3.6(b), 3.7(b)–(d), 3.8(a), (c)–(e), 4.9(b)–(d), 4.10(b), (d), 4.11(a)–(d), 5.12(a)–(d), 5.13(c); SimultaneousFeasibilityOfPrices 1.1(a), (d), 1.2(c), 1.21(b), 1.3(c), 1.4(a), (b), 1.5(b), 1.6(b), (c), 1.7(c), (d), 2.9(a), 3.11(a)–(d), 3.12(d), (e). The section that PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding is at its open head under the title the README gives.
- Pins: `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean: finite α, injective f, g, a permutation σ with σ(f a) = g a) and `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean).
- Ownership: expeditions, stages, tickets, trampolines and the relabelling of traces are stated in no roadmap on main and at no open head (searched for trampoline, expedition, relabelled trace and thawing: the only hits are in SimultaneousFeasibilityOfPricesPartII, which names expeditions and hands "the expeditions, their stages and laws" to this roadmap in its scope, as the SimultaneousFeasibilityOfPrices design does). The package makes no supplier addition (`additions.json` is empty, the plan declares no gap) and the README has no gap. The pull request changes only the package folder and its reports.
- Policy: no pull-request number, process narrative, machine path or source line number in the README or the Lean file; every section has a Locators line and a Needs line.

Filed text: 15 sections compared (with the scope and conventions paragraphs of board issue 41542); departures: none. 5.14(e) is carried as corrected by the repair of round 1 (its row `corrected`, checked above against the library's `mint`); the filed citations "Part I §n" follow those texts to the ids they have in the two base designs, and "PressureLawsAndTaggedPackets §2(a)" to §1.6 of that roadmap's open head. Beyond the filed text and checked above: 4.13(f), 5.15(c), the sentence that 4.13(c) needs nothing of D, Tao10 in the Classification, the Checks, and the Needs entries added in round 1.

Source independence: 15 passages compared with 3 sources (eleven docstrings of the library, those of Trampoline, Bounce, joint, the header of Thaw, Cut, Feasible, the sound cut, Draft, Mint, Model and value, beside 1.2, 1.3, 4.11, 4.12 and 5.14; items (1)–(3) of OAI26TSF lines 11966–11983 beside the comparison lines of 2.6; Tao10 lines 374–379 beside the Classification of 4.13), none shared beyond five consecutive words ("at two strictly increasing tiers", OAI26TSF lines 11979–11980) and forced terms; largest share OAI26lib, 15 of 27 locators (11 of OAI26TSF, 1 of Tao10); contents compared with OAI26lib, a folder of modules without a table of contents, whose list of files I read: independent, each section drawing on two to nine files and the order of the layers being forced by the Needs 2.5 → 2.4, 2.6 → 2.5, 3.8 → 2.6, 3.10 → 3.9 → 3.8, 4.12 → 4.11 → 3.10, 5.15 → 4.13 → 4.12.

Research link: The twelve laws and readiness are the hypotheses behind the family's counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI (2026), on Tate–Shafarevich groups; 4.13(c) is the price counterpart of Ruzsa's triangle inequality in entropy form (Tao, 2010). Rests on the README (Summary, 2.6, 4.13) and on OAI26TSF pp. 238–249 and Tao10 Theorem 1.10.

Scope: POSSIBLY OUT OF SCOPE — The published-mathematics test fails for one headline no decision covers: the reverse estimate for every working machine (4.13(f)) is written here; OAI26lib (openai/math, unrefereed) carries only its ready form (IPC/Reverse.lean) and no refereed source states it. The other three headlines and all central notions are carried by OAI26lib (maintainers' decision 1). Field: mathematics. Tao10, compared only: Combin. Probab. Comput. 19 (2010), venue from the manifest. No cited author matches the pull request's author.

## Not verifiable

- The two base roadmaps have no accepted text. Their designs were read as last submitted to the board; a later repair of either can renumber a section or a clause letter that this README cites.
- IPC/Machine, Expedition, Stage, TestCast, Box, Draw, Play, Honor and Mask were not opened this round (the first three were set beside 2.4–2.7 and 3.8 by both passes of round 1). The route of *honors* in 5.15 was read against the law's statement in the base design only.
- "Proved in the collection's Lean development" was checked by reading declarations with proof terms as text; nothing was built.
- The consumer sentences on SimultaneousFeasibilityOfPricesPartIV and the SimultaneousArithmeticRealization parts rest on texts that are not in the roadmap repository.
- The venue of Tao10 was not read on the publisher's page.

## Source issues

- none

## For the human reviewers

- **Scope.** 4.13(f), a Summary headline, generalises the library's `Ready.reverse` from (dust, fee(vol α)) to arbitrary (φ ≥ 0, ψ); it is proved by the route in the README and stated in no source (README lines 10, 475–479, 499).
- **Order.** ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, cited by 106 of the 118 Needs items, are board designs under review, in neither the merge order nor the roadmap repository; this roadmap stands at line 547 of the order and belongs after both.
- **Licence.** openai/math is Apache-2.0 with the copyright placeholder unfilled (filed text, board issue 41542); the README restates the library's definitions in prose and lists its file and declaration names; `Suggested.lean` declares nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8537b63b4a6b777ec96d3a0c9b91f4ce3f50a762", "job": "RT-SimultaneousFeasibilityOfPricesPartIII~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
